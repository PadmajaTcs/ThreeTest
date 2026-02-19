import fs from 'fs';
import path from 'path';
import { globSync } from 'glob';

export type TestCounts = {
  total: number;
  security: number;
  functional: number;
  other: number;
};

export type VersionCounts = {
  v2: number;
  v3: number;
  v4: number;
  unversioned: number;
};

export type DetailedCounts = {
  byType: TestCounts;
  byVersion: VersionCounts;
  byTypeAndVersion: {
    security: VersionCounts;
    functional: VersionCounts;
  };
};

function countTests(): void {
  // Running from API/API-Tests (pipeline workingDirectory)
  const testDir = path.join(process.cwd(), 'tests');

  try {
    const testFiles = globSync('**/*.spec.ts', { cwd: testDir, nodir: true });

    const counts: DetailedCounts = {
      byType: { total: 0, security: 0, functional: 0, other: 0 },
      byVersion: { v2: 0, v3: 0, v4: 0, unversioned: 0 },
      byTypeAndVersion: {
        security: { v2: 0, v3: 0, v4: 0, unversioned: 0 },
        functional: { v2: 0, v3: 0, v4: 0, unversioned: 0 },
      },
    };

    console.log('🔍 Analyzing test files...');
    console.log(`Found ${testFiles.length} test files`);

    for (const file of testFiles) {
      const filePath = path.join(testDir, file);
      const content = fs.readFileSync(filePath, 'utf-8');

      // ✅ Count actual test cases only, not describe blocks
      const testMatches = content.match(/(?:^|\W)test(?:\.(?:only|skip|fixme))?\s*\(/g) || [];
      const numberOfTests = testMatches.length;

      if (numberOfTests === 0) {continue;}

      counts.byType.total += numberOfTests;

      // Detect tags from file content (works because you tag at describe-level)
      const hasSecurityTag = /@security/i.test(content);
      const hasFunctionalTag = /@functional/i.test(content);

      const hasV2Tag = /@v2/i.test(content);
      const hasV3Tag = /@v3/i.test(content);
      const hasV4Tag = /@v4/i.test(content);

      // Prefer newest version if multiple exist in same file
      let version: keyof VersionCounts = 'unversioned';
      if (hasV4Tag) {version = 'v4';}
      else if (hasV3Tag) {version = 'v3';}
      else if (hasV2Tag) {version = 'v2';}

      counts.byVersion[version] += numberOfTests;

      if (hasSecurityTag) {
        counts.byType.security += numberOfTests;
        counts.byTypeAndVersion.security[version] += numberOfTests;
      } else if (hasFunctionalTag) {
        counts.byType.functional += numberOfTests;
        counts.byTypeAndVersion.functional[version] += numberOfTests;
      } else {
        counts.byType.other += numberOfTests;
      }
    }

    console.log('\n📊 TEST COUNTING RESULTS');
    console.log('========================\n');

    console.log('📋 Overall Summary:');
    console.log(`  Total Tests: ${counts.byType.total}`);
    console.log(`  Security Tests: ${counts.byType.security}`);
    console.log(`  Functional Tests: ${counts.byType.functional}`);
    console.log(`  Other Tests: ${counts.byType.other}`);

    console.log('\n🔢 By Version:');
    console.log(`  v2: ${counts.byVersion.v2}`);
    console.log(`  v3: ${counts.byVersion.v3}`);
    console.log(`  v4: ${counts.byVersion.v4}`);
    console.log(`  Unversioned: ${counts.byVersion.unversioned}`);

    console.log('\n🔒 Security Tests by Version:');
    console.log(`  v2: ${counts.byTypeAndVersion.security.v2}`);
    console.log(`  v3: ${counts.byTypeAndVersion.security.v3}`);
    console.log(`  v4: ${counts.byTypeAndVersion.security.v4}`);
    console.log(`  Unversioned: ${counts.byTypeAndVersion.security.unversioned}`);

    console.log('\n⚙️  Functional Tests by Version:');
    console.log(`  v2: ${counts.byTypeAndVersion.functional.v2}`);
    console.log(`  v3: ${counts.byTypeAndVersion.functional.v3}`);
    console.log(`  v4: ${counts.byTypeAndVersion.functional.v4}`);
    console.log(`  Unversioned: ${counts.byTypeAndVersion.functional.unversioned}`);

    console.log('\n🤖 CI Output (JSON):');
    console.log(JSON.stringify(
      {
        total: counts.byType.total,
        security: counts.byType.security,
        functional: counts.byType.functional,
        other: counts.byType.other,
        byVersion: counts.byVersion,
        securityByVersion: counts.byTypeAndVersion.security,
        functionalByVersion: counts.byTypeAndVersion.functional,
      },
      null,
      2
    ));
  } catch (error) {
    console.error('❌ Error counting tests:', error);
    process.exit(1);
  }
}

if (require.main === module) {
  countTests();
}

export { countTests };
