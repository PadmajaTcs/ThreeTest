import type { TestTypeBreakdown } from '@/lib/types';

interface TestTypeBreakdownProps {
  byType: TestTypeBreakdown[];
}

const typeColors = {
  security: { bg: 'bg-red-100', text: 'text-red-700', bar: 'bg-red-500' },
  functional: { bg: 'bg-blue-100', text: 'text-blue-700', bar: 'bg-blue-500' },
  other: { bg: 'bg-gray-100', text: 'text-gray-700', bar: 'bg-gray-500' },
};

const typeIcons = {
  security: '🔒',
  functional: '⚙️',
  other: '📦',
};

export default function TestTypeBreakdown({ byType }: TestTypeBreakdownProps) {
  return (
    <div className="rounded-lg border border-gray-200 bg-white p-6 shadow-sm">
      <h2 className="mb-4 text-lg font-semibold text-gray-900">Test Type Breakdown</h2>
      <div className="space-y-4">
        {byType.map((item) => {
          const colors = typeColors[item.type];
          const passRate = item.metrics.total > 0
            ? (item.metrics.passed / item.metrics.total) * 100
            : 0;

          return (
            <div key={item.type} className="space-y-2">
              <div className="flex items-center justify-between">
                <div className="flex items-center gap-2">
                  <span className="text-xl">{typeIcons[item.type]}</span>
                  <span className={`px-2 py-1 rounded text-sm font-medium ${colors.bg} ${colors.text}`}>
                    {item.type.charAt(0).toUpperCase() + item.type.slice(1)}
                  </span>
                </div>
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
