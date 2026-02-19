import { NextResponse } from "next/server";
import fs from "fs";
import path from "path";

export const dynamic = "force-dynamic";

export async function GET() {
  try {
    const filePath = path.join(
      process.cwd(),
      "public",
      "data",
      "test-results.json",
    );

    if (!fs.existsSync(filePath)) {
      return NextResponse.json(
        { error: "Test results file not found" },
        { status: 404, headers: { "Cache-Control": "no-store" } },
      );
    }

    const fileContent = fs.readFileSync(filePath, "utf-8");
    const testResults = JSON.parse(fileContent);

    // Check if this is already parsed data (from the pipeline)
    if (testResults.summary && testResults.byType && testResults.byVersion) {
      // If we don't have testResults array, try to find the raw data
      if (!testResults.testResults) {
        // Look for raw suites data in the same file or try to reconstruct from summary
        return NextResponse.json({
          ...testResults,
          testResults: [] // Empty array for now, will be enhanced when we have raw data
        }, {
          headers: { "Cache-Control": "no-store" },
        });
      }
      
      return NextResponse.json(testResults, {
        headers: { "Cache-Control": "no-store" },
      });
    }

    // This is raw Playwright data, parse it
    const { parseTestResults } = await import("@/lib/data-parser");
    const parsedData = parseTestResults(testResults);

    return NextResponse.json({
      ...parsedData,
      testResults: parsedData.testResults || []
    }, {
      headers: { "Cache-Control": "no-store" },
    });
  } catch (error) {
    return NextResponse.json(
      {
        error: "Failed to load test results",
        details: error instanceof Error ? error.message : "Unknown error",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } },
    );
  }
}
