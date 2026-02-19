'use client';

import { useState, useMemo, useEffect } from 'react';
import type { Status, TestType, VersionKey, TestResult } from '@/lib/types';

interface TestTableProps {
  testResults: TestResult[];
}

const statusColors = {
  passed: 'bg-green-100 text-green-800',
  failed: 'bg-red-100 text-red-800',
  skipped: 'bg-yellow-100 text-yellow-800',
  timedOut: 'bg-orange-100 text-orange-800',
  interrupted: 'bg-purple-100 text-purple-800',
};

const statusLabels = {
  passed: 'Passed',
  failed: 'Failed',
  skipped: 'Skipped',
  timedOut: 'Timed Out',
  interrupted: 'Interrupted',
};

const typeColors = {
  security: 'bg-blue-100 text-blue-800',
  functional: 'bg-indigo-100 text-indigo-800',
  other: 'bg-gray-100 text-gray-800',
};

const versionColors = {
  v2: 'bg-cyan-100 text-cyan-800',
  v3: 'bg-emerald-100 text-emerald-800',
  v4: 'bg-violet-100 text-violet-800',
  unversioned: 'bg-slate-100 text-slate-800',
};

export default function TestTable({ testResults }: TestTableProps) {
  if (!testResults || testResults.length === 0) {
    return (
      <div className="rounded-lg border border-gray-200 bg-white p-6 shadow-sm">
        <div className="text-center py-12">
          <h2 className="text-lg font-semibold text-gray-900 mb-2">Individual Test Results</h2>
          <p className="text-gray-500 mb-4">
            Detailed test results are not available in the current data format.
          </p>
          <div className="text-sm text-gray-400 max-w-md mx-auto">
            The pipeline currently stores aggregated metrics (total, passed, failed) but not individual test details.
            To show individual test results, the data collection needs to be updated to preserve raw test execution data.
          </div>
        </div>
      </div>
    );
  }

  const [filter, setFilter] = useState<{
    status: Status | 'all';
    type: TestType | 'all';
    version: VersionKey | 'all';
    sortBy: 'name' | 'status' | 'duration' | 'type' | 'version';
    sortOrder: 'asc' | 'desc';
    groupBy: 'none' | 'file' | 'type' | 'version' | 'status';
  }>({
    status: 'all',
    type: 'all',
    version: 'all',
    sortBy: 'name',
    sortOrder: 'asc',
    groupBy: 'none',
  });

  const [visibleCount, setVisibleCount] = useState(50);
  const TESTS_PER_PAGE = 50;
  const filteredAndSortedResults = useMemo(() => {
    let filtered = testResults.filter((test) => {
      if (filter.status !== 'all' && test.status !== filter.status) return false;
      if (filter.type !== 'all' && test.type !== filter.type) return false;
      if (filter.version !== 'all' && test.version !== filter.version) return false;
      return true;
    });

    // Sorting
    filtered.sort((a, b) => {
      let comparison = 0;
      
      switch (filter.sortBy) {
        case 'name':
          comparison = a.title.localeCompare(b.title);
          break;
        case 'status':
          comparison = a.status.localeCompare(b.status);
          break;
        case 'duration':
          comparison = a.duration - b.duration;
          break;
        case 'type':
          comparison = a.type.localeCompare(b.type);
          break;
        case 'version':
          comparison = a.version.localeCompare(b.version);
          break;
      }

      return filter.sortOrder === 'asc' ? comparison : -comparison;
    });

    return filtered;
  }, [testResults, filter]);

  const [previousFilterKey, setPreviousFilterKey] = useState('');
  const currentFilterKey = JSON.stringify(filter);
  
  useEffect(() => {
    if (currentFilterKey !== previousFilterKey) {
      setVisibleCount(50);
      setPreviousFilterKey(currentFilterKey);
    }
  }, [currentFilterKey, previousFilterKey]);

  const visibleResults = useMemo(() => {
    return filteredAndSortedResults.slice(0, visibleCount);
  }, [filteredAndSortedResults, visibleCount]);

  const hasMore = filteredAndSortedResults.length > visibleCount;
  const showLoadMore = hasMore && filter.groupBy === 'none';

  const groupedResults = useMemo(() => {
    if (filter.groupBy === 'none') {
      return { '': filteredAndSortedResults };
    }

    return filteredAndSortedResults.reduce((groups, test) => {
      let key = '';
      switch (filter.groupBy) {
        case 'file':
          key = test.file || 'No file';
          break;
        case 'type':
          key = test.type;
          break;
        case 'version':
          key = test.version;
          break;
        case 'status':
          key = test.status;
          break;
      }

      if (!groups[key]) {
        groups[key] = [];
      }
      groups[key].push(test);
      return groups;
    }, {} as Record<string, TestResult[]>);
  }, [filteredAndSortedResults, filter.groupBy]);

  const handleSort = (sortBy: typeof filter.sortBy) => {
    setFilter(prev => ({
      ...prev,
      sortBy,
      sortOrder: prev.sortBy === sortBy && prev.sortOrder === 'asc' ? 'desc' : 'asc'
    }));
  };

  const formatDuration = (ms: number) => {
    if (ms < 1000) return `${ms}ms`;
    if (ms < 60000) return `${(ms / 1000).toFixed(1)}s`;
    return `${(ms / 60000).toFixed(1)}m`;
  };

  const getFileName = (filePath: string) => {
    const parts = filePath.split('/');
    return parts[parts.length - 1] || filePath;
  };

  const uniqueFiles = useMemo(() => {
    return Array.from(new Set(testResults.map(test => test.file).filter(Boolean)));
  }, [testResults]);

  const sortIndicator = (column: typeof filter.sortBy) => {
    if (filter.sortBy !== column) return null;
    return filter.sortOrder === 'asc' ? ' ↑' : ' ↓';
  };

  const Tooltip = ({ text, children }: { text: string; children: React.ReactNode }) => {
    const [isVisible, setIsVisible] = useState(false);
    const [position, setPosition] = useState({ top: 0, left: 0 });

    const handleMouseEnter = (e: React.MouseEvent) => {
      const rect = e.currentTarget.getBoundingClientRect();
      setPosition({
        top: rect.bottom + window.scrollY + 8,
        left: rect.left + window.scrollX,
      });
      setIsVisible(true);
    };

    const handleFocus = (e: React.FocusEvent) => {
      const rect = e.currentTarget.getBoundingClientRect();
      setPosition({
        top: rect.bottom + window.scrollY + 8,
        left: rect.left + window.scrollX,
      });
      setIsVisible(true);
    };

    return (
      <div className="relative">
        <div
          onMouseEnter={handleMouseEnter}
          onMouseLeave={() => setIsVisible(false)}
          onFocus={handleFocus}
          onBlur={() => setIsVisible(false)}
          tabIndex={0}
          role="button"
          aria-label={text}
          aria-describedby="tooltip-content"
        >
          {children}
        </div>
        {isVisible && (
          <div
            id="tooltip-content"
            className="fixed z-50 max-w-md rounded bg-gray-900 p-3 text-sm text-white shadow-lg"
            style={{ top: `${position.top}px`, left: `${position.left}px` }}
            role="tooltip"
            aria-live="polite"
          >
            <div className="break-words">{text}</div>
            <div className="absolute -top-2 left-4 h-0 w-0 border-l-8 border-r-8 border-b-8 border-transparent border-b-gray-900"></div>
          </div>
        )}
      </div>
    );
  };

  return (
    <div className="rounded-lg border border-gray-200 bg-white p-6 shadow-sm">
      {/* Header */}
      <div className="mb-6">
        <h2 className="text-lg font-semibold text-gray-900 mb-4">
          Test Results ({filter.groupBy === 'none' ? `${visibleResults.length} of ${filteredAndSortedResults.length}` : `${filteredAndSortedResults.length}`} of {testResults.length})
        </h2>
        
        {/* Filters */}
        <div className="space-y-4">
          {/* Status Filter */}
          <div className="flex flex-wrap gap-2">
            <span className="text-sm font-medium text-gray-700 self-center">Status:</span>
            <button
              onClick={() => setFilter(prev => ({ ...prev, status: 'all' }))}
              className={`rounded px-3 py-1 text-sm font-medium transition-colors ${
                filter.status === 'all'
                  ? 'bg-gray-900 text-white'
                  : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
              }`}
            >
              All
            </button>
            {(Object.keys(statusLabels) as Status[]).map((status) => (
              <button
                key={status}
                onClick={() => setFilter(prev => ({ ...prev, status }))}
                className={`rounded px-3 py-1 text-sm font-medium transition-colors ${
                  filter.status === status
                    ? statusColors[status]
                    : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                }`}
              >
                {statusLabels[status]}
              </button>
            ))}
          </div>

          {/* Type and Version Filters */}
          <div className="flex flex-wrap gap-4">
            <div className="flex flex-wrap gap-2">
              <span className="text-sm font-medium text-gray-700 self-center">Type:</span>
              <button
                onClick={() => setFilter(prev => ({ ...prev, type: 'all' }))}
                className={`rounded px-3 py-1 text-sm font-medium transition-colors ${
                  filter.type === 'all'
                    ? 'bg-gray-900 text-white'
                    : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                }`}
              >
                All
              </button>
              {(['security', 'functional', 'other'] as TestType[]).map((type) => (
                <button
                  key={type}
                  onClick={() => setFilter(prev => ({ ...prev, type }))}
                  className={`rounded px-3 py-1 text-sm font-medium transition-colors ${
                    filter.type === type
                      ? typeColors[type]
                      : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                  }`}
                >
                  {type.charAt(0).toUpperCase() + type.slice(1)}
                </button>
              ))}
            </div>

            <div className="flex flex-wrap gap-2">
              <span className="text-sm font-medium text-gray-700 self-center">Version:</span>
              <button
                onClick={() => setFilter(prev => ({ ...prev, version: 'all' }))}
                className={`rounded px-3 py-1 text-sm font-medium transition-colors ${
                  filter.version === 'all'
                    ? 'bg-gray-900 text-white'
                    : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                }`}
              >
                All
              </button>
              {(['v2', 'v3', 'v4', 'unversioned'] as VersionKey[]).map((version) => (
                <button
                  key={version}
                  onClick={() => setFilter(prev => ({ ...prev, version }))}
                  className={`rounded px-3 py-1 text-sm font-medium transition-colors ${
                    filter.version === version
                      ? versionColors[version]
                      : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                  }`}
                >
                  {version === 'unversioned' ? 'None' : version.toUpperCase()}
                </button>
              ))}
            </div>
          </div>

          {/* Grouping and Sorting */}
          <div className="flex flex-wrap gap-4">
            <div className="flex items-center gap-2">
              <span className="text-sm font-medium text-gray-700">Group by:</span>
              <select
                value={filter.groupBy}
                onChange={(e) => setFilter(prev => ({ ...prev, groupBy: e.target.value as any }))}
                className="rounded border border-gray-300 px-3 py-1 text-sm"
              >
                <option value="none">None</option>
                <option value="file">File</option>
                <option value="type">Type</option>
                <option value="version">Version</option>
                <option value="status">Status</option>
              </select>
            </div>
          </div>
        </div>
      </div>

      {/* Results */}
      <div className="overflow-x-auto">
        {filter.groupBy === 'none' ? (
          <div>
            <table className="min-w-full divide-y divide-gray-200">
              <thead className="bg-gray-50">
                <tr>
                  <th 
                    className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500 cursor-pointer hover:bg-gray-100"
                    onClick={() => handleSort('name')}
                  >
                    Test Name{sortIndicator('name')}
                  </th>
                  <th className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500">
                    File
                  </th>
                  <th 
                    className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500 cursor-pointer hover:bg-gray-100"
                    onClick={() => handleSort('type')}
                  >
                    Type{sortIndicator('type')}
                  </th>
                  <th 
                    className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500 cursor-pointer hover:bg-gray-100"
                    onClick={() => handleSort('version')}
                  >
                    Version{sortIndicator('version')}
                  </th>
                  <th 
                    className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500 cursor-pointer hover:bg-gray-100"
                    onClick={() => handleSort('status')}
                  >
                    Status{sortIndicator('status')}
                  </th>
                  <th 
                    className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500 cursor-pointer hover:bg-gray-100"
                    onClick={() => handleSort('duration')}
                  >
                    Duration{sortIndicator('duration')}
                  </th>
                </tr>
              </thead>
              <tbody className="divide-y divide-gray-200 bg-white">
                {visibleResults.length === 0 ? (
                  <tr>
                    <td colSpan={6} className="px-4 py-8 text-center text-gray-500">
                      No tests found
                    </td>
                  </tr>
                ) : (
                  visibleResults.map((test, index) => (
                    <tr key={`${test.title}-${test.file}-${index}`} className="hover:bg-gray-50">
                      <td className="px-4 py-4 text-sm font-medium text-gray-900 max-w-xs">
                        <Tooltip text={test.title}>
                          <div className="truncate">{test.title}</div>
                        </Tooltip>
                      </td>
                      <td className="px-4 py-4 text-sm text-gray-500 max-w-xs">
                        <Tooltip text={test.file || 'No file'}>
                          <div className="truncate">
                            {test.file ? getFileName(test.file) : 'No file'}
                          </div>
                        </Tooltip>
                      </td>
                      <td className="px-4 py-4 text-sm">
                        <span className={`inline-flex rounded-full px-2 py-1 text-xs font-medium ${typeColors[test.type]}`}>
                          {test.type.charAt(0).toUpperCase() + test.type.slice(1)}
                        </span>
                      </td>
                      <td className="px-4 py-4 text-sm">
                        <span className={`inline-flex rounded-full px-2 py-1 text-xs font-medium ${versionColors[test.version]}`}>
                          {test.version === 'unversioned' ? 'None' : test.version.toUpperCase()}
                        </span>
                      </td>
                      <td className="px-4 py-4 text-sm">
                        <span className={`inline-flex rounded-full px-2 py-1 text-xs font-medium ${statusColors[test.status]}`}>
                          {statusLabels[test.status]}
                        </span>
                      </td>
                      <td className="px-4 py-4 text-sm text-gray-500">
                        {formatDuration(test.duration)}
                      </td>
                    </tr>
                  ))
                )}
              </tbody>
            </table>
            
            {showLoadMore && (
              <div className="mt-4 text-center">
                <button
                  onClick={() => setVisibleCount(prev => Math.min(prev + TESTS_PER_PAGE, filteredAndSortedResults.length))}
                  className="rounded bg-blue-600 px-6 py-2 text-sm font-medium text-white transition-colors hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2"
                >
                  Load More ({filteredAndSortedResults.length - visibleCount} remaining)
                </button>
              </div>
            )}
          </div>
        ) : (
          Object.entries(groupedResults).map(([groupKey, groupTests]) => (
            <div key={groupKey} className="mb-6">
              <div className="mb-3">
                <h3 className="text-sm font-semibold text-gray-700">
                  {groupKey} ({groupTests.length})
                </h3>
              </div>
              
              <table className="min-w-full divide-y divide-gray-200">
                <thead className="bg-gray-50">
                  <tr>
                    <th 
                      className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500 cursor-pointer hover:bg-gray-100"
                      onClick={() => handleSort('name')}
                    >
                      Test Name{sortIndicator('name')}
                    </th>
                    <th className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500">
                      File
                    </th>
                    <th 
                      className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500 cursor-pointer hover:bg-gray-100"
                      onClick={() => handleSort('type')}
                    >
                      Type{sortIndicator('type')}
                    </th>
                    <th 
                      className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500 cursor-pointer hover:bg-gray-100"
                      onClick={() => handleSort('version')}
                    >
                      Version{sortIndicator('version')}
                    </th>
                    <th 
                      className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500 cursor-pointer hover:bg-gray-100"
                      onClick={() => handleSort('status')}
                    >
                      Status{sortIndicator('status')}
                    </th>
                    <th 
                      className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-gray-500 cursor-pointer hover:bg-gray-100"
                      onClick={() => handleSort('duration')}
                    >
                      Duration{sortIndicator('duration')}
                    </th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-gray-200 bg-white">
                  {groupTests.length === 0 ? (
                    <tr>
                      <td colSpan={6} className="px-4 py-8 text-center text-gray-500">
                        No tests found
                      </td>
                    </tr>
                  ) : (
                    groupTests.slice(0, 50).map((test, index) => (
                      <tr key={`${test.title}-${test.file}-${index}`} className="hover:bg-gray-50">
                        <td className="px-4 py-4 text-sm font-medium text-gray-900 max-w-xs">
                          <Tooltip text={test.title}>
                            <div className="truncate">{test.title}</div>
                          </Tooltip>
                        </td>
                        <td className="px-4 py-4 text-sm text-gray-500 max-w-xs">
                          <Tooltip text={test.file || 'No file'}>
                            <div className="truncate">
                              {test.file ? getFileName(test.file) : 'No file'}
                            </div>
                          </Tooltip>
                        </td>
                        <td className="px-4 py-4 text-sm">
                          <span className={`inline-flex rounded-full px-2 py-1 text-xs font-medium ${typeColors[test.type]}`}>
                            {test.type.charAt(0).toUpperCase() + test.type.slice(1)}
                          </span>
                        </td>
                        <td className="px-4 py-4 text-sm">
                          <span className={`inline-flex rounded-full px-2 py-1 text-xs font-medium ${versionColors[test.version]}`}>
                            {test.version === 'unversioned' ? 'None' : test.version.toUpperCase()}
                          </span>
                        </td>
                        <td className="px-4 py-4 text-sm">
                          <span className={`inline-flex rounded-full px-2 py-1 text-xs font-medium ${statusColors[test.status]}`}>
                            {statusLabels[test.status]}
                          </span>
                        </td>
                        <td className="px-4 py-4 text-sm text-gray-500">
                          {formatDuration(test.duration)}
                        </td>
                      </tr>
                    ))
                  )}
                </tbody>
              </table>
              {groupTests.length > 50 && (
                <div className="mt-2 text-center text-sm text-gray-500">
                  Showing 50 of {groupTests.length} tests in this group
                </div>
              )}
            </div>
          ))
        )}
      </div>
    </div>
  );
}