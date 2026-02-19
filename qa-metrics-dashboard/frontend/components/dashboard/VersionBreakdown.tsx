import type { VersionBreakdown } from '@/lib/types';

interface VersionBreakdownProps {
  byVersion: VersionBreakdown[];
}

const versionColors = {
  v2: { bg: 'bg-purple-100', text: 'text-purple-700', bar: 'bg-purple-500' },
  v3: { bg: 'bg-indigo-100', text: 'text-indigo-700', bar: 'bg-indigo-500' },
  v4: { bg: 'bg-cyan-100', text: 'text-cyan-700', bar: 'bg-cyan-500' },
  unversioned: { bg: 'bg-gray-100', text: 'text-gray-700', bar: 'bg-gray-500' },
};

const versionLabels = {
  v2: 'API v2',
  v3: 'API v3',
  v4: 'API v4',
  unversioned: 'Unversioned',
};

export default function VersionBreakdown({ byVersion }: VersionBreakdownProps) {
  return (
    <div className="rounded-lg border border-gray-200 bg-white p-6 shadow-sm">
      <h2 className="mb-4 text-lg font-semibold text-gray-900">API Version Breakdown</h2>
      <div className="space-y-4">
        {byVersion.map((item) => {
          const colors = versionColors[item.version];
          const passRate = item.metrics.total > 0
            ? (item.metrics.passed / item.metrics.total) * 100
            : 0;

          return (
            <div key={item.version} className="space-y-2">
              <div className="flex items-center justify-between">
                <span className={`px-2 py-1 rounded text-sm font-medium ${colors.bg} ${colors.text}`}>
                  {versionLabels[item.version]}
                </span>
                <span className="text-sm text-gray-600">
                  {item.metrics.passed}/{item.metrics.total} passed
                </span>
              </div>
              <div className="h-2 w-full rounded-full bg-gray-200">
                <div
                  className={`h-2 rounded-full transition-all duration-300 ${colors.bar}`}
                  style={{ width: `${passRate}%` }}
                />
              </div>
              <div className="flex justify-between text-xs text-gray-500">
                <span>Passed: {item.metrics.passed}</span>
                <span>Failed: {item.metrics.failed}</span>
                <span>Skipped: {item.metrics.skipped}</span>
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
