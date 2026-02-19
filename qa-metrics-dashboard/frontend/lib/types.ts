export type Status = 'passed' | 'failed' | 'skipped' | 'timedOut' | 'interrupted';
export type VersionKey = 'v2' | 'v3' | 'v4' | 'unversioned';
export type TestType = 'security' | 'functional' | 'other';

export interface Bucket {
  total: number;
  passed: number;
  failed: number;
  skipped: number;
  timedOut: number;
  interrupted: number;
}

export interface TestSummary {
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
  summary: TestSummary;
  byType: TestTypeBreakdown[];
  byVersion: VersionBreakdown[];
  testResults: TestResult[];
  lastUpdated: string;
}

export interface TestResult {
  title: string;
  status: Status;
  type: TestType;
  version: VersionKey;
  duration: number;
  file: string;
}
