'use client';

import useSWR from 'swr';
import { RefreshCw } from 'lucide-react';
import SummaryCards from '@/components/dashboard/SummaryCards';
import TestTypeBreakdown from '@/components/dashboard/TestTypeBreakdown';
import VersionBreakdown from '@/components/dashboard/VersionBreakdown';
import StatusChart from '@/components/dashboard/StatusChart';
import TestTable from '@/components/dashboard/TestTable';
import type { DashboardData } from '@/lib/types';

const fetcher = (url: string) => fetch(url).then((res) => res.json());

export default function DashboardPage() {
  const { data, error, isLoading, mutate } = useSWR<DashboardData>('/api/test-results', fetcher, {
    refreshInterval: 60000,
  });

  const handleRefresh = () => {
    mutate();
  };

  if (isLoading) {
    return (
      <div className="flex min-h-screen items-center justify-center bg-gray-50">
        <div className="text-center">
          <div className="mb-4 h-12 w-12 animate-spin rounded-full border-4 border-gray-300 border-t-blue-600 mx-auto" />
          <p className="text-gray-600">Loading test results...</p>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="flex min-h-screen items-center justify-center bg-gray-50">
        <div className="rounded-lg border border-red-200 bg-red-50 p-8 text-center">
          <h2 className="mb-2 text-xl font-semibold text-red-800">Error Loading Test Results</h2>
          <p className="text-red-600">
            {error instanceof Error ? error.message : 'Failed to load test results'}
          </p>
          <button
            onClick={handleRefresh}
            className="mt-4 rounded bg-red-600 px-4 py-2 text-white hover:bg-red-700"
          >
            Retry
          </button>
        </div>
      </div>
    );
  }

  if (!data) {
    return (
      <div className="flex min-h-screen items-center justify-center bg-gray-50">
        <div className="rounded-lg border border-yellow-200 bg-yellow-50 p-8 text-center">
          <h2 className="mb-2 text-xl font-semibold text-yellow-800">No Test Results Found</h2>
          <p className="text-yellow-600">
            Please run the tests first to generate test results.
          </p>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gray-50">
      {/* Header */}
      <header className="border-b border-gray-200 bg-white">
        <div className="mx-auto max-w-7xl px-4 py-6 sm:px-6 lg:px-8">
          <div className="flex items-center justify-between">
            <div>
              <h1 className="text-3xl font-bold text-gray-900">QA Metrics Dashboard</h1>
              <p className="mt-1 text-sm text-gray-500">
                Last updated: {new Date(data.lastUpdated).toLocaleString()}
              </p>
            </div>
            <button
              onClick={handleRefresh}
              className="flex items-center gap-2 rounded-lg bg-blue-600 px-4 py-2 text-white transition-colors hover:bg-blue-700"
            >
              <RefreshCw className="h-4 w-4" />
              Refresh
            </button>
          </div>
        </div>
      </header>

      {/* Main Content */}
      <main className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
        <div className="space-y-8">
          {/* Summary Cards */}
          <SummaryCards summary={data.summary} />

          {/* Charts and Breakdowns */}
          <div className="grid gap-6 lg:grid-cols-2">
            <StatusChart summary={data.summary} />
            <TestTypeBreakdown byType={data.byType} />
          </div>

          {/* Version Breakdown */}
          <VersionBreakdown byVersion={data.byVersion} />

          {/* Test Table */}
          <TestTable testResults={data.testResults || []} />
        </div>
      </main>

      {/* Footer */}
      <footer className="border-t border-gray-200 bg-white">
        <div className="mx-auto max-w-7xl px-4 py-6 sm:px-6 lg:px-8">
          <p className="text-center text-sm text-gray-500">
            QA Metrics Dashboard - WHO
          </p>
        </div>
      </footer>
    </div>
  );
}
