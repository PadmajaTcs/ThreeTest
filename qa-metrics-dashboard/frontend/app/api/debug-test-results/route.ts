import { NextResponse } from 'next/server'
import fs from 'fs'
import path from 'path'

export const dynamic = 'force-dynamic'

export async function GET() {
  try {
    const filePath = path.join(process.cwd(), 'public', 'data', 'test-results.json')
    
    if (!fs.existsSync(filePath)) {
      return NextResponse.json({
        exists: false,
        path: filePath,
        error: 'File not found'
      })
    }

    const stats = fs.statSync(filePath)
    const fileContent = fs.readFileSync(filePath, 'utf-8')
    const testResults = JSON.parse(fileContent)
    
    return NextResponse.json({
      exists: true,
      path: filePath,
      size: stats.size,
      lastModified: stats.mtime.toISOString(),
      keys: Object.keys(testResults),
      hasSummary: !!testResults.summary,
      hasByType: !!testResults.byType,
      hasByVersion: !!testResults.byVersion,
      hasSuites: !!testResults.suites,
      sampleData: {
        summaryKeys: testResults.summary ? Object.keys(testResults.summary) : null,
        suitesCount: testResults.suites ? testResults.suites.length : null,
        statsKeys: testResults.stats ? Object.keys(testResults.stats) : null
      }
    })
  } catch (error) {
    return NextResponse.json({
      error: 'Debug endpoint failed',
      details: error instanceof Error ? error.message : 'Unknown error',
      stack: error instanceof Error ? error.stack : null
    }, { status: 500 })
  }
}