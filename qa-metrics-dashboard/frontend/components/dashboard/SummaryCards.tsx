import type { TestSummary } from "@/lib/types";

const MINUTES_PER_MANUAL_TEST = 4;
const ENGINEER_COST_PER_HOUR = 30;
const WEEKLY_AUTOMATED_TESTS_TARGET = 100;

const formatHours = (hours: number): string => {
  const totalMinutes = Math.round(hours * 60);
  const h = Math.floor(totalMinutes / 60);
  const m = totalMinutes % 60;
  
  if (h === 0) {
    return `${m}m`;
  } else if (m === 0) {
    return `${h}h`;
  } else {
    return `${h}h ${m}m`;
  }
};

interface SummaryCardsProps {
  summary: TestSummary;
}

export default function SummaryCards({ summary }: SummaryCardsProps) {
  const totalManualMinutes = summary.total * MINUTES_PER_MANUAL_TEST; // total 28 * 4 = 112
  const hoursSavedPerRun = totalManualMinutes / 60;
  const costSavedPerRun = hoursSavedPerRun * ENGINEER_COST_PER_HOUR;
  
  const weeklyHoursSaved = (WEEKLY_AUTOMATED_TESTS_TARGET * MINUTES_PER_MANUAL_TEST) / 60;
  const weeklyCostSaved = weeklyHoursSaved * ENGINEER_COST_PER_HOUR;
  
  const monthlyHoursSaved = weeklyHoursSaved * 4;
  const monthlyCostSaved = weeklyCostSaved * 4;

  const roiCards = [
    {
      label: "Cost Saved Per Run",
      value: `$${costSavedPerRun.toFixed(2)}`,
      color: "bg-green-500",
      textColor: "text-green-600",
      description: "Estimated cost savings from automation",
    },
    {
      label: "Hours Saved Per Run",
      value: formatHours(hoursSavedPerRun),
      color: "bg-blue-500",
      textColor: "text-blue-600",
      description: "Time saved from manual testing",
    },
    {
      label: "Weekly Cost Saved",
      value: `$${weeklyCostSaved.toFixed(2)}`,
      color: "bg-emerald-500",
      textColor: "text-emerald-600",
      description: "Based on target of 100 weekly automated tests",
    },
    {
      label: "Weekly Hours Saved",
      value: formatHours(weeklyHoursSaved),
      color: "bg-indigo-500",
      textColor: "text-indigo-600",
      description: "Time saved per week with automation",
    },
    {
      label: "Monthly Cost Saved",
      value: `$${monthlyCostSaved.toFixed(2)}`,
      color: "bg-purple-500",
      textColor: "text-purple-600",
      description: "4-week projection",
    },
    {
      label: "Monthly Hours Saved",
      value: formatHours(monthlyHoursSaved),
      color: "bg-orange-500",
      textColor: "text-orange-600",
      description: "4-week projection",
    },
  ];

  const testMetricCards = [
    {
      label: "Pass Rate",
      value: `${summary.passRate.toFixed(1)}%`,
      color: "bg-teal-500",
      textColor: "text-teal-600",
    },
    {
      label: "Total Tests",
      value: summary.total,
      color: "bg-gray-500",
      textColor: "text-gray-600",
    },
    {
      label: "Passed",
      value: summary.passed,
      color: "bg-green-500",
      textColor: "text-green-600",
    },
    {
      label: "Failed",
      value: summary.failed,
      color: "bg-red-500",
      textColor: "text-red-600",
    },
    {
      label: "Skipped",
      value: summary.skipped,
      color: "bg-yellow-500",
      textColor: "text-yellow-600",
    },
    {
      label: "Timed Out",
      value: summary.timedOut,
      color: "bg-orange-500",
      textColor: "text-orange-600",
    },
    {
      label: "Interrupted",
      value: summary.interrupted,
      color: "bg-purple-500",
      textColor: "text-purple-600",
    },
  ];

  return (
    <div className="space-y-6">
      {/* ROI Section - Prominent Display */}
      <div>
        <h2 className="text-lg font-semibold text-gray-900 mb-4">Automation ROI</h2>
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
          {roiCards.map((card) => (
            <div
              key={card.label}
              className="rounded-lg border border-gray-200 bg-white p-6 shadow-md transition-shadow hover:shadow-lg"
            >
              <p className="text-sm font-medium text-gray-500">{card.label}</p>
              <p className={`mt-2 text-3xl font-bold ${card.textColor}`}>
                {card.value}
              </p>
              {card.description && (
                <p className="mt-2 text-xs text-gray-400">{card.description}</p>
              )}
            </div>
          ))}
        </div>
      </div>

      {/* Test Metrics Section */}
      <div>
        <h2 className="text-lg font-semibold text-gray-900 mb-4">Test Metrics</h2>
        <div className="grid grid-cols-2 gap-4 md:grid-cols-4 lg:grid-cols-7">
          {testMetricCards.map((card) => (
            <div
              key={card.label}
              className="rounded-lg border border-gray-200 bg-white p-4 shadow-sm transition-shadow hover:shadow-md"
            >
              <p className="text-sm font-medium text-gray-500">{card.label}</p>
              <p className={`mt-2 text-2xl font-bold ${card.textColor}`}>
                {card.value}
              </p>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
