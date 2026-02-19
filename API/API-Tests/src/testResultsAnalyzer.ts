import fs from 'fs';
import path from 'path';

type Status = 'passed' | 'failed' | 'skipped' | 'timedOut' | 'interrupted';
type VersionKey = 'v2' | 'v3' | 'v4' | 'unversioned';
type TestType = 'security' | 'functional' | 'other';

export type Bucket = {
  total: number;
  passed: number;
  failed: number;
  skipped: number;
  timedOut: number;
  interrupted: number;
};

export type TestSummary = {
  total: number;
  passed: number;
  failed: number;
  skipped: number;
  timedOut: number;
  interrupted: number;

  security: Bucket;
  functional: Bucket;
  other: Bucket;

  byVersion: Record<VersionKey, Bucket>;
};

export interface DashboardTestSummary {
  total: number;
  passed: number;
  failed: number;
  skipped: number;
  timedOut: number;
  interrupted: number;
  passRate: number;
  failRate: number;
}

export interface TestTypeBreakdown {
  type: TestType;
  metrics: Bucket;
}

export interface VersionBreakdown {
  version: VersionKey;
  metrics: Bucket;
}

export interface DashboardData {
  summary: DashboardTestSummary;
  byType: TestTypeBreakdown[];
  byVersion: VersionBreakdown[];
  lastUpdated: string;
}

type AnnotationLike = { description?: string; type?: string };

function emptyBucket(): Bucket {
  return { total: 0, passed: 0, failed: 0, skipped: 0, timedOut: 0, interrupted: 0 };
}

function bump(bucket: Bucket, status: Status) {
  bucket.total++;
  bucket[status]++;
}

function asStatus(raw: unknown): Status {
  if (raw === 'passed' || raw === 'failed' || raw === 'skipped' || raw === 'timedOut' || raw === 'interrupted') {
    return raw;
  }
  return 'skipped';
}

function getFinalStatus(test: unknown): Status {
  if (typeof test !== 'object' || test === null) {
    return 'skipped';
  }
  
  const testObj = test as Record<string, unknown>;
  const results = Array.isArray(testObj.results) ? testObj.results : [];
  const last = results.length ? results[results.length - 1] : null;
  
  if (typeof last !== 'object' || last === null) {
    return 'skipped';
  }
  
  const lastResult = last as Record<string, unknown>;
  return asStatus(lastResult.status ?? 'skipped');
}

function normalizeTags(tags: unknown[]): Set<string> {
  const out = new Set<string>();
  for (const t of tags ?? []) {
    if (typeof t !== 'string') {continue;}
    const clean = t.trim().replace(/^@/, '').toLowerCase();
    if (clean) {out.add(clean);}
  }
  return out;
}

function getTagsFromContext(
  test: unknown, spec: unknown, suite: unknown
): Set<string> {
  const merged = new Set<string>();

  // Helper to extract tags from an object
  const extractTags = (obj: unknown): unknown[] => {
    if (typeof obj !== 'object' || obj === null) {
      return [];
    }
    const objWithTags = obj as Record<string, unknown>;
    return Array.isArray(objWithTags.tags) ? objWithTags.tags : [];
  };

  // Main source (your JSON shows tags here)
  for (const t of normalizeTags(extractTags(spec))) {merged.add(t);}
  for (const t of normalizeTags(extractTags(suite))) {merged.add(t);}
  for (const t of normalizeTags(extractTags(test))) {merged.add(t);}

  // Helper to extract annotations from an object
  const extractAnnotations = (obj: unknown): AnnotationLike[] => {
    if (typeof obj !== 'object' || obj === null) {
      return [];
    }
    const objWithAnnotations = obj as Record<string, unknown>;
    const annotations = Array.isArray(objWithAnnotations.annotations) ? objWithAnnotations.annotations : [];
    
    return annotations.map(ann => {
      if (typeof ann !== 'object' || ann === null) {
        return {};
      }
      const annObj = ann as Record<string, unknown>;
      return {
        description: typeof annObj.description === 'string' ? annObj.description : undefined,
        type: typeof annObj.type === 'string' ? annObj.type : undefined
      };
    });
  };

  const anns: AnnotationLike[] = [
    ...extractAnnotations(test),
    ...extractAnnotations(spec),
    ...extractAnnotations(suite),
  ];
  
  for (const a of anns) {
    const desc = typeof a.description === 'string' ? a.description.trim() : '';
    if (desc.startsWith('@')) {merged.add(desc.slice(1).toLowerCase());}
  }

  return merged;
}

function pickVersion(tags: Set<string>): VersionKey {
  // You often have multiple versions (v3 + v4) -> choose newest to avoid undercounting v4.
  if (tags.has('v4')) {return 'v4';}
  if (tags.has('v3')) {return 'v3';}
  if (tags.has('v2')) {return 'v2';}
  return 'unversioned';
}

function walkSuite(suite: unknown,
  onSpec: (spec: unknown, owningSuite: unknown) => void) {
  if (typeof suite !== 'object' || suite === null) {
    return;
  }
  
  const suiteObj = suite as Record<string, unknown>;
  const specs = Array.isArray(suiteObj.specs) ? suiteObj.specs : [];
  for (const spec of specs) {onSpec(spec, suite);}
  
  const childSuites = Array.isArray(suiteObj.suites) ? suiteObj.suites : [];
  for (const child of childSuites) {walkSuite(child, onSpec);}
}

function analyzeTestResults(): void {
  // Pipeline runs with workingDirectory API/API-Tests -> use cwd for stability
  const repoRoot = process.cwd();

  const resultsDir = path.join(repoRoot, 'test-results');
  const jsonResultsPath = path.join(resultsDir, 'e2e-json-results.json');

  try {
    if (!fs.existsSync(jsonResultsPath)) {
      console.log('ℹ️  No tests executed. Test results JSON file not found.');
      console.log(`   Looking for: ${jsonResultsPath}`);
      
      const emptySummary: TestSummary = {
        total: 0,
        passed: 0,
        failed: 0,
        skipped: 0,
        timedOut: 0,
        interrupted: 0,
        security: emptyBucket(),
        functional: emptyBucket(),
        other: emptyBucket(),
        byVersion: {
          v2: emptyBucket(),
          v3: emptyBucket(),
          v4: emptyBucket(),
          unversioned: emptyBucket(),
        },
      };

      console.log('\n📊 TEST EXECUTION SUMMARY');
      console.log('==========================\n');
      console.log('📋 Overall Results: No tests executed');
      
      console.log('\n🤖 CI Output (JSON):');
      console.log(JSON.stringify(
        emptySummary, null, 2
      ));

      // Export empty metrics in dashboard format
      const dashboardData = convertToDashboardFormat(emptySummary);
      const outputPath = path.join(resultsDir, 'test-results.json');
      fs.writeFileSync(outputPath, JSON.stringify(
        dashboardData, null, 2
      ));
      console.log(`\n📦 Metrics exported to: ${outputPath}`);
      
      return; // Exit gracefully without error
    }

    console.log('📊 Analyzing test execution results...');
    const resultsJson = JSON.parse(fs.readFileSync(jsonResultsPath, 'utf-8'));

    const summary: TestSummary = {
      total: 0,
      passed: 0,
      failed: 0,
      skipped: 0,
      timedOut: 0,
      interrupted: 0,

      security: emptyBucket(),
      functional: emptyBucket(),
      other: emptyBucket(),

      byVersion: {
        v2: emptyBucket(),
        v3: emptyBucket(),
        v4: emptyBucket(),
        unversioned: emptyBucket(),
      },
    };

    const suites = resultsJson.suites ?? [];

    for (const suite of suites) {
      walkSuite(suite, (spec, owningSuite) => {
        if (typeof spec !== 'object' || spec === null) {
          return;
        }
        
        const specObj = spec as Record<string, unknown>;
        const tests = Array.isArray(specObj.tests) ? specObj.tests : [];
        for (const test of tests) {
          // ✅ Skip setup project entirely
          if (typeof test === 'object' && test !== null) {
            const testObj = test as Record<string, unknown>;
            if (testObj.projectName === 'setup') {
              return;
            }
          }

          const status = getFinalStatus(test);
          const tags = getTagsFromContext(
            test, spec, owningSuite
          );

          const isSecurity = tags.has('security');
          const isFunctional = tags.has('functional');
          const version = pickVersion(tags);

          // Overall counts
          summary.total++;
          summary[status]++;

          // Version counts
          bump(summary.byVersion[version], status);

          // Type counts
          if (isSecurity) {bump(summary.security, status);}
          else if (isFunctional) {bump(summary.functional, status);}
          else {bump(summary.other, status);}
        }
      });
    }

    console.log('\n📊 TEST EXECUTION SUMMARY');
    console.log('==========================\n');

    console.log('📋 Overall Results:');
    console.log(`  Total Tests: ${summary.total}`);
    console.log(`  ✅ Passed: ${summary.passed}`);
    console.log(`  ❌ Failed: ${summary.failed}`);
    console.log(`  ⏭️  Skipped: ${summary.skipped}`);
    console.log(`  ⏰ Timed Out: ${summary.timedOut}`);
    console.log(`  🛑 Interrupted: ${summary.interrupted}`);

    const successRate = summary.total > 0 ? ((summary.passed / summary.total) * 100).toFixed(1) : '0.0';
    console.log(`  📈 Success Rate: ${successRate}%`);

    console.log('\n🔒 Security Tests:');
    console.log(`  Total: ${summary.security.total} | ✅ ${summary.security.passed} | ❌ ${summary.security.failed} | ⏭️ ${summary.security.skipped} | ⏰ ${summary.security.timedOut} | 🛑 ${summary.security.interrupted}`);

    console.log('\n⚙️  Functional Tests:');
    console.log(`  Total: ${summary.functional.total} | ✅ ${summary.functional.passed} | ❌ ${summary.functional.failed} | ⏭️ ${summary.functional.skipped} | ⏰ ${summary.functional.timedOut} | 🛑 ${summary.functional.interrupted}`);

    console.log('\n🔢 By Version:');
    (['v2', 'v3', 'v4', 'unversioned'] as const).forEach((v) => {
      const b = summary.byVersion[v];
      console.log(`  ${v}: Total ${b.total} | ✅ ${b.passed} | ❌ ${b.failed} | ⏭️ ${b.skipped} | ⏰ ${b.timedOut} | 🛑 ${b.interrupted}`);
    });

    console.log('\n🤖 CI Output (JSON):');
    console.log(JSON.stringify(
      summary, null, 2
    ));

    // Export metrics in dashboard format
    const dashboardData = convertToDashboardFormat(summary);
    const outputPath = path.join(resultsDir, 'test-results.json');
    fs.writeFileSync(outputPath, JSON.stringify(
      dashboardData, null, 2
    ));
    console.log(`\n📦 Metrics exported to: ${outputPath}`);
  } catch (error) {
    console.error('❌ Error analyzing test results:', error);
    process.exit(1);
  }
}

function convertToDashboardFormat(summary: TestSummary): DashboardData {
  const dashboardSummary: DashboardTestSummary = {
    total: summary.total,
    passed: summary.passed,
    failed: summary.failed,
    skipped: summary.skipped,
    timedOut: summary.timedOut,
    interrupted: summary.interrupted,
    passRate: summary.total > 0 ? (summary.passed / summary.total) * 100 : 0,
    failRate: summary.total > 0 ? (summary.failed / summary.total) * 100 : 0,
  };

  const byType: TestTypeBreakdown[] = [
    { type: 'security', metrics: summary.security },
    { type: 'functional', metrics: summary.functional },
    { type: 'other', metrics: summary.other },
  ];

  const byVersion: VersionBreakdown[] = [
    { version: 'v2', metrics: summary.byVersion.v2 },
    { version: 'v3', metrics: summary.byVersion.v3 },
    { version: 'v4', metrics: summary.byVersion.v4 },
    { version: 'unversioned', metrics: summary.byVersion.unversioned },
  ];

  return {
    summary: dashboardSummary,
    byType,
    byVersion,
    lastUpdated: new Date().toISOString(),
  };
}

if (require.main === module) {
  analyzeTestResults();
}

export { analyzeTestResults, convertToDashboardFormat };