'use client';

import { PieChart, Pie, Cell, ResponsiveContainer, Legend, Tooltip } from 'recharts';
import type { TestSummary } from '@/lib/types';

interface StatusChartProps {
  summary: TestSummary;
}

const COLORS = {
  passed: '#22c55e',
  failed: '#ef4444',
  skipped: '#eab308',
  timedOut: '#f97316',
  interrupted: '#a855f7',
};

const STATUS_LABELS = {
  passed: 'Passed',
  failed: 'Failed',
  skipped: 'Skipped',
  timedOut: 'Timed Out',
  interrupted: 'Interrupted',
};

export default function StatusChart({ summary }: StatusChartProps) {
  const data = [
    { name: STATUS_LABELS.passed, value: summary.passed, color: COLORS.passed },
    { name: STATUS_LABELS.failed, value: summary.failed, color: COLORS.failed },
    { name: STATUS_LABELS.skipped, value: summary.skipped, color: COLORS.skipped },
    { name: STATUS_LABELS.timedOut, value: summary.timedOut, color: COLORS.timedOut },
    { name: STATUS_LABELS.interrupted, value: summary.interrupted, color: COLORS.interrupted },
  ].filter((item) => item.value > 0);

  if (data.length === 0) {
    return (
      <div className="flex h-64 items-center justify-center rounded-lg border border-gray-200 bg-white p-6 shadow-sm">
        <p className="text-gray-500">No test data available</p>
      </div>
    );
  }

  return (
    <div className="rounded-lg border border-gray-200 bg-white p-6 shadow-sm">
      <h2 className="mb-4 text-lg font-semibold text-gray-900">Test Status Distribution</h2>
      <div className="h-64">
        <ResponsiveContainer width="100%" height="100%">
          <PieChart>
            <Pie
              data={data}
              cx="50%"
              cy="50%"
              innerRadius={60}
              outerRadius={80}
              paddingAngle={2}
              dataKey="value"
              label={({ name, percent }) => `${name} ${((percent ?? 0) * 100).toFixed(0)}%`}
            >
              {data.map((entry, index) => (
                <Cell key={`cell-${index}`} fill={entry.color} />
              ))}
            </Pie>
            <Tooltip />
            <Legend />
          </PieChart>
        </ResponsiveContainer>
      </div>
    </div>
  );
}
