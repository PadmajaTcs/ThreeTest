import type { Status, VersionKey, TestType, Bucket, DashboardData, TestResult } from './types';

type AnnotationLike = { description?: string; type?: string };
type Test = { results?: Array<{ status?: string; duration?: number }>; projectName?: string; title?: string; annotations?: AnnotationLike[]; tags?: string[] };
type Spec = { title?: string; file?: string; tests?: Test[]; tags?: string[]; annotations?: AnnotationLike[] };
type Suite = { specs?: Spec[]; suites?: Suite[]; tags?: string[]; annotations?: AnnotationLike[] };
type PlaywrightResults = { suites?: Suite[] };

function emptyBucket(): Bucket {
  return { total: 0, passed: 0, failed: 0, skipped: 0, timedOut: 0, interrupted: 0 };
}

function bump(bucket: Bucket, status: Status) {
  bucket.total++;
  bucket[status]++;
}

const VALID_STATUSES: Set<Status> = new Set(['passed', 'failed', 'skipped', 'timedOut', 'interrupted']);

function isStatus(value: unknown): value is Status {
  return typeof value === 'string' && VALID_STATUSES.has(value as Status);
}

function asStatus(raw: unknown): Status {
  if (isStatus(raw)) {
    return raw;
  }
  
  if (raw !== undefined && raw !== null) {
    console.warn(`Invalid test status: ${String(raw)}. Falling back to 'skipped'.`);
  }
  
  return 'skipped';
}

function getFinalStatus(test: Test): Status {
  const results = Array.isArray(test?.results) ? test.results : [];
  const last = results.length ? results[results.length - 1] : null;
  return asStatus(last?.status ?? 'skipped');
}

function normalizeTags(tags: string[] | undefined): Set<string> {
  const out = new Set<string>();
  for (const t of tags ?? []) {
    if (typeof t !== 'string') { continue; }
    const clean = t.trim().replace(/^@/, '').toLowerCase();
    if (clean) { out.add(clean); }
  }
  return out;
}

function getTagsFromContext(test: Test, spec: Spec, suite: Suite): Set<string> {
  const merged = new Set<string>();

  for (const t of normalizeTags(spec?.tags)) { merged.add(t); }
  for (const t of normalizeTags(suite?.tags)) { merged.add(t); }
  for (const t of normalizeTags(test?.tags)) { merged.add(t); }

  const anns: AnnotationLike[] = [
    ...(Array.isArray(test?.annotations) ? test.annotations : []),
    ...(Array.isArray(spec?.annotations) ? spec.annotations : []),
    ...(Array.isArray(suite?.annotations) ? suite.annotations : []),
  ];

  for (const a of anns) {
    const desc = typeof a.description === 'string' ? a.description.trim() : '';
    if (desc.startsWith('@')) { merged.add(desc.slice(1).toLowerCase()); }
  }

  return merged;
}

function pickVersion(tags: Set<string>): VersionKey {
  if (tags.has('v4')) { return 'v4'; }
  if (tags.has('v3')) { return 'v3'; }
  if (tags.has('v2')) { return 'v2'; }
  return 'unversioned';
}

function pickTestType(tags: Set<string>): TestType {
  if (tags.has('security')) { return 'security'; }
  if (tags.has('functional')) { return 'functional'; }
  return 'other';
}

function walkSuite(suite: Suite, onSpec: (spec: Spec, owningSuite: Suite) => void) {
  for (const spec of suite?.specs ?? []) { onSpec(spec, suite); }
  for (const child of suite?.suites ?? []) { walkSuite(child, onSpec); }
}

export function parseTestResults(resultsJson: PlaywrightResults): DashboardData {
  const summary = {
    total: 0,
    passed: 0,
    failed: 0,
    skipped: 0,
    timedOut: 0,
    interrupted: 0,
    passRate: 0,
    failRate: 0,
  };

  const security = emptyBucket();
  const functional = emptyBucket();
  const other = emptyBucket();

  const byVersion = {
    v2: emptyBucket(),
    v3: emptyBucket(),
    v4: emptyBucket(),
    unversioned: emptyBucket(),
  };

  const testResults: TestResult[] = [];

  const suites = resultsJson.suites ?? [];

  for (const suite of suites) {
    walkSuite(suite, (spec, owningSuite) => {
      const tests = spec?.tests ?? [];
      for (const test of tests) {
        // Skip setup project entirely
        if (test?.projectName === 'setup') { return; }

        const status = getFinalStatus(test);
        const tags = getTagsFromContext(test, spec, owningSuite);
        const version = pickVersion(tags);
        const type = pickTestType(tags);

        // Overall counts
        summary.total++;
        summary[status]++;

        // Version counts
        bump(byVersion[version], status);

        // Type counts
        if (type === 'security') {
          bump(security, status);
        } else if (type === 'functional') {
          bump(functional, status);
        } else {
          bump(other, status);
        }

        // Collect test result for table
        const duration = test?.results?.[0]?.duration || 0;
        testResults.push({
          title: spec?.title || test?.title || 'Unknown',
          status,
          type,
          version,
          duration,
          file: spec?.file || '',
        });
      }
    });
  }

  // Calculate rates
  summary.passRate = summary.total > 0 ? (summary.passed / summary.total) * 100 : 0;
  summary.failRate = summary.total > 0 ? (summary.failed / summary.total) * 100 : 0;

  return {
    summary,
    byType: [
      { type: 'security', metrics: security },
      { type: 'functional', metrics: functional },
      { type: 'other', metrics: other },
    ],
    byVersion: [
      { version: 'v2', metrics: byVersion.v2 },
      { version: 'v3', metrics: byVersion.v3 },
      { version: 'v4', metrics: byVersion.v4 },
      { version: 'unversioned', metrics: byVersion.unversioned },
    ],
    testResults,
    lastUpdated: new Date().toISOString(),
  };
}
