# Test Results UI Dashboard - Architecture Design

## Executive Summary

This document outlines the architecture for a simple, modern test results dashboard that displays API test execution results. The dashboard will visualize test metrics including pass/fail rates, test categorization by type (security, functional, other), and API version breakdown (v2, v3, v4, unversioned).

---

## 1. Tech Stack Selection

### Recommended Stack: Next.js 14+ with App Router

**Framework:** Next.js 14+ (App Router)

- **Why Next.js?**
  - Native Vercel support with zero-config deployment
  - Built-in API routes for serving data
  - Server-side rendering for fast initial load
  - Static site generation capabilities
  - Excellent developer experience with hot reload
  - Strong TypeScript support
  - Built-in image optimization and font optimization

**UI Library:** shadcn/ui + Tailwind CSS

- **Why shadcn/ui?**
  - Modern, accessible component library
  - Built on Radix UI primitives
  - Fully customizable (copy-paste components, not npm package)
  - Excellent TypeScript support
  - Lightweight and performant
  - Beautiful default styling with Tailwind CSS

**Charts:** Recharts

- **Why Recharts?**
  - Simple, declarative API
  - Built on D3.js but with React-friendly abstraction
  - Excellent TypeScript support
  - Responsive by default
  - Lightweight compared to alternatives

**Icons:** Lucide React

- **Why Lucide?**
  - Modern, consistent icon set
  - Tree-shakeable (only import what you use)
  - Excellent TypeScript support
  - Actively maintained

**Alternative Options Considered:**

- **Vite + React:** Faster dev experience, but requires more setup for Vercel deployment
- **Create React App:** Deprecated, not recommended
- **Vue 3 + Nuxt:** Good alternative, but Next.js has better Vercel integration

---

## 2. Project Structure

### Location: `/qa-metrics-dashboard/frontend`

```
qa-metrics-dashboard/
├── frontend/                          # Next.js application
│   ├── app/                          # App Router directory
│   │   ├── api/                      # API routes
│   │   │   └── test-results/         # Test results API endpoint
│   │   │       └── route.ts          # Serves test results JSON
│   │   ├── layout.tsx                # Root layout
│   │   └── page.tsx                  # Dashboard home page
│   ├── components/                   # React components
│   │   ├── ui/                       # shadcn/ui components
│   │   │   ├── card.tsx
│   │   │   ├── badge.tsx
│   │   │   └── button.tsx
│   │   ├── dashboard/                # Dashboard-specific components
│   │   │   ├── SummaryCards.tsx      # Overall metrics cards
│   │   │   ├── TestTypeBreakdown.tsx # Security/Functional/Other breakdown
│   │   │   ├── VersionBreakdown.tsx  # v2/v3/v4/unversioned breakdown
│   │   │   ├── StatusChart.tsx       # Pass/fail pie chart
│   │   │   └── TestTable.tsx         # Detailed test results table
│   │   └── layout/                   # Layout components
│   │       ├── Header.tsx
│   │       └── Footer.tsx
│   ├── lib/                          # Utility functions
│   │   ├── types.ts                  # TypeScript type definitions
│   │   ├── utils.ts                  # Helper functions
│   │   └── data-parser.ts            # Test results data parser
│   ├── public/                       # Static assets
│   │   └── test-results.json         # Copied test results (optional)
│   ├── package.json
│   ├── tsconfig.json
│   ├── tailwind.config.ts
│   ├── next.config.js
│   └── vercel.json                   # Vercel configuration
├── data/                             # Shared data directory
│   └── test-results/                 # Test results JSON files
│       └── e2e-json-results.json     # Source test results
└── README.md                         # Project documentation
```

---

## 3. Data Flow Architecture

### Data Flow Diagram

```mermaid
graph TD
    A[Playwright Tests] -->|Generate JSON| B[test-results/e2e-json-results.json]
    B -->|Copy/Link| C[qa-metrics-dashboard/data/test-results/]
    C -->|API Route| D[/api/test-results]
    D -->|Fetch| E[Dashboard Components]
    E -->|Display| F[User Interface]

    style A fill:#e1f5fe
    style B fill:#fff3e0
    style C fill:#fff3e0
    style D fill:#e8f5e9
    style E fill:#f3e5f5
    style F fill:#fce4ec
```

### Data Flow Steps

1. **Test Execution**
   - Playwright tests run and generate `e2e-json-results.json` in `API/API-Tests/test-results/`

2. **Data Ingestion**
   - Test results JSON is copied or symlinked to `qa-metrics-dashboard/data/test-results/`
   - This can be automated via a post-test script or CI/CD pipeline

3. **API Route**
   - Next.js API route at `/api/test-results` reads and serves the JSON data
   - API route can perform data transformation if needed

4. **Component Fetching**
   - Dashboard components fetch data from the API route on mount
   - Data is cached using React Query or SWR for performance

5. **Display**
   - Components parse and display the data in various visualizations

### Data Transformation

The API route will transform the raw test results into a more UI-friendly format:

```typescript
// Raw data structure (from testResultsAnalyzer.ts)
{
  total: number,
  passed: number,
  failed: number,
  skipped: number,
  timedOut: number,
  interrupted: number,
  security: Bucket,
  functional: Bucket,
  other: Bucket,
  byVersion: Record<VersionKey, Bucket>
}

// Transformed for UI (with calculated metrics)
{
  summary: {
    total: number,
    passed: number,
    failed: number,
    skipped: number,
    timedOut: number,
    interrupted: number,
    passRate: number,
    failRate: number
  },
  byType: [
    { type: 'security', ...metrics },
    { type: 'functional', ...metrics },
    { type: 'other', ...metrics }
  ],
  byVersion: [
    { version: 'v2', ...metrics },
    { version: 'v3', ...metrics },
    { version: 'v4', ...metrics },
    { version: 'unversioned', ...metrics }
  ]
}
```

---

## 4. Component Architecture

### Component Hierarchy

```mermaid
graph TD
    A[Dashboard Page] --> B[Header]
    A --> C[SummaryCards]
    A --> D[TestTypeBreakdown]
    A --> E[VersionBreakdown]
    A --> F[StatusChart]
    A --> G[TestTable]
    A --> H[Footer]

    C --> C1[TotalTestsCard]
    C --> C2[PassedTestsCard]
    C --> C3[FailedTestsCard]
    C --> C4[PassRateCard]

    D --> D1[SecurityCard]
    D --> D2[FunctionalCard]
    D --> D3[OtherCard]

    E --> E1[v2Card]
    E --> E2[v3Card]
    E --> E3[v4Card]
    E --> E4[UnversionedCard]

    F --> F1[PieChart]
    F --> F2[BarChart]

    G --> G1[TableHeader]
    G --> G2[TableBody]
    G --> G3[TableRow]
```

### Key Components

#### 1. **Dashboard Page** (`app/page.tsx`)

- Main container component
- Orchestrates all dashboard components
- Handles data fetching and state management
- Responsive layout using CSS Grid/Flexbox

#### 2. **SummaryCards** (`components/dashboard/SummaryCards.tsx`)

- Displays overall test metrics
- Shows: Total Tests, Passed, Failed, Pass Rate
- Uses Card component from shadcn/ui
- Color-coded indicators (green for pass, red for fail)

#### 3. **TestTypeBreakdown** (`components/dashboard/TestTypeBreakdown.tsx`)

- Displays breakdown by test type (security, functional, other)
- Shows metrics for each type
- Uses mini bar charts or progress bars
- Clickable to filter detailed view

#### 4. **VersionBreakdown** (`components/dashboard/VersionBreakdown.tsx`)

- Displays breakdown by API version (v2, v3, v4, unversioned)
- Shows metrics for each version
- Uses mini bar charts or progress bars
- Clickable to filter detailed view

#### 5. **StatusChart** (`components/dashboard/StatusChart.tsx`)

- Visual representation of test status distribution
- Pie chart showing pass/fail/skipped/timedOut/interrupted
- Bar chart showing trends over time (if historical data available)
- Uses Recharts library

#### 6. **TestTable** (`components/dashboard/TestTable.tsx`)

- Detailed table view of test results
- Sortable columns
- Filterable by type and version
- Expandable rows for test details
- Pagination for large datasets

#### 7. **Header** (`components/layout/Header.tsx`)

- Application title and branding
- Last updated timestamp
- Refresh button to reload data
- Theme toggle (light/dark mode)

#### 8. **Footer** (`components/layout/Footer.tsx`)

- Copyright information
- Links to documentation
- Version information

### Component Props Interface

```typescript
// lib/types.ts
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

export interface Bucket {
  total: number;
  passed: number;
  failed: number;
  skipped: number;
  timedOut: number;
  interrupted: number;
}

export interface TestTypeBreakdown {
  type: "security" | "functional" | "other";
  metrics: Bucket;
}

export interface VersionBreakdown {
  version: "v2" | "v3" | "v4" | "unversioned";
  metrics: Bucket;
}

export interface DashboardData {
  summary: TestSummary;
  byType: TestTypeBreakdown[];
  byVersion: VersionBreakdown[];
  lastUpdated: string;
}
```

---

## 5. API/Backend Strategy

### Recommendation: Serverless API Routes (No Backend Needed)

**Approach:** Use Next.js API Routes to serve test results data

**Why No Separate Backend?**

- Test results are static JSON files
- No authentication required (internal dashboard)
- No database needed
- Simpler deployment and maintenance
- Lower cost and complexity
- Vercel handles API routes seamlessly

### API Route Implementation

**File:** `app/api/test-results/route.ts`

```typescript
import { NextResponse } from "next/server";
import fs from "fs";
import path from "path";

export async function GET() {
  try {
    // Read test results from shared data directory
    const dataPath = path.join(
      process.cwd(),
      "../data/test-results/e2e-json-results.json",
    );

    if (!fs.existsSync(dataPath)) {
      return NextResponse.json(
        { error: "Test results not found" },
        { status: 404 },
      );
    }

    const rawData = fs.readFileSync(dataPath, "utf-8");
    const testResults = JSON.parse(rawData);

    // Transform data for UI consumption
    const transformedData = transformTestResults(testResults);

    return NextResponse.json(transformedData);
  } catch (error) {
    return NextResponse.json(
      { error: "Failed to load test results" },
      { status: 500 },
    );
  }
}

function transformTestResults(data: any): DashboardData {
  // Calculate pass/fail rates
  const passRate =
    data.total > 0 ? ((data.passed / data.total) * 100).toFixed(1) : "0.0";

  const failRate =
    data.total > 0 ? ((data.failed / data.total) * 100).toFixed(1) : "0.0";

  return {
    summary: {
      ...data,
      passRate: parseFloat(passRate),
      failRate: parseFloat(failRate),
    },
    byType: [
      { type: "security", metrics: data.security },
      { type: "functional", metrics: data.functional },
      { type: "other", metrics: data.other },
    ],
    byVersion: [
      { version: "v2", metrics: data.byVersion.v2 },
      { version: "v3", metrics: data.byVersion.v3 },
      { version: "v4", metrics: data.byVersion.v4 },
      { version: "unversioned", metrics: data.byVersion.unversioned },
    ],
    lastUpdated: new Date().toISOString(),
  };
}
```

### Data Refresh Strategy

**Option 1: Manual Refresh**

- User clicks refresh button in UI
- Components re-fetch data from API route

**Option 2: Auto-refresh (Optional)**

- Use `useSWR` or `React Query` with polling
- Refresh every 5-10 minutes
- Can be configured via environment variable

**Option 3: Webhook (Advanced)**

- CI/CD pipeline triggers webhook after test completion
- Webhook invalidates cache and triggers re-fetch
- More complex but provides real-time updates

### Caching Strategy

- **Browser Cache:** Cache API responses for 5 minutes
- **Vercel Edge Cache:** Cache API responses at edge for 1 minute
- **React Query Cache:** Client-side caching with automatic revalidation

---

## 6. Local Development Setup

### Prerequisites

- Node.js 18+ (LTS version recommended)
- npm or yarn or pnpm
- Git

### Setup Steps

#### 1. Initialize Next.js Project

```bash
# Navigate to qa-metrics-dashboard directory
cd qa-metrics-dashboard

# Create Next.js app with TypeScript and Tailwind
npx create-next-app@latest frontend --typescript --tailwind --eslint --app --src-dir=false --import-alias="@/*"

# Navigate into the project
cd frontend
```

#### 2. Install Dependencies

```bash
# Install shadcn/ui
npx shadcn-ui@latest init

# Install required shadcn/ui components
npx shadcn-ui@latest add card badge button

# Install additional dependencies
npm install recharts lucide-react swr clsx tailwind-merge

# Install TypeScript types
npm install -D @types/node
```

#### 3. Configure Project

**Update `next.config.js`:**

```javascript
/** @type {import('next').NextConfig} */
const nextConfig = {
  // Allow serving static files from parent directory
  experimental: {
    serverActions: {
      bodySizeLimit: "2mb",
    },
  },
};

module.exports = nextConfig;
```

**Update `tsconfig.json`:**

```json
{
  "compilerOptions": {
    "paths": {
      "@/*": ["./*"]
    }
  }
}
```

#### 4. Set Up Data Directory

```bash
# Create data directory structure
mkdir -p ../data/test-results

# Copy or symlink test results
# Option A: Copy (simpler)
cp ../../API/API-Tests/test-results/e2e-json-results.json ../data/test-results/

# Option B: Symlink (auto-updating)
ln -s ../../API/API-Tests/test-results/e2e-json-results.json ../data/test-results/e2e-json-results.json
```

#### 5. Run Development Server

```bash
# Start development server
npm run dev

# Open browser to http://localhost:3000
```

#### 6. Environment Variables (Optional)

Create `.env.local`:

```env
# API refresh interval in milliseconds (optional)
NEXT_PUBLIC_REFRESH_INTERVAL=300000

# Enable/disable auto-refresh
NEXT_PUBLIC_AUTO_REFRESH=true
```

### Development Workflow

1. **Make Changes:** Edit components in `components/` directory
2. **Hot Reload:** Changes appear automatically in browser
3. **Test Data:** Update test results JSON to see changes
4. **Build Check:** Run `npm run build` to verify production build

---

## 7. Vercel Deployment Strategy

### Deployment Architecture

```mermaid
graph LR
    A[Git Push] --> B[Vercel Build]
    B --> C[Next.js Build]
    C --> D[Deploy to Edge Network]
    D --> E[Global CDN]
    E --> F[Users]

    G[API Routes] --> D
    H[Static Assets] --> D
```

### Deployment Steps

#### 1. Prepare for Deployment

**Create `vercel.json`:**

```json
{
  "buildCommand": "cd frontend && npm run build",
  "outputDirectory": "frontend/.next",
  "installCommand": "cd frontend && npm install",
  "framework": "nextjs",
  "regions": ["iad1"],
  "functions": {
    "app/api/**/*.ts": {
      "maxDuration": 10
    }
  }
}
```

**Update `package.json` scripts:**

```json
{
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint"
  }
}
```

#### 2. Deploy via Vercel CLI

```bash
# Install Vercel CLI
npm i -g vercel

# Login to Vercel
vercel login

# Deploy project
vercel --prod
```

#### 3. Deploy via Vercel Dashboard

1. Go to [vercel.com](https://vercel.com)
2. Click "Add New Project"
3. Import from Git repository
4. Configure build settings:
   - **Framework Preset:** Next.js
   - **Root Directory:** `frontend`
   - **Build Command:** `npm run build`
   - **Output Directory:** `.next`
5. Click "Deploy"

#### 4. Environment Variables (Vercel)

Set these in Vercel project settings:

- `NEXT_PUBLIC_REFRESH_INTERVAL`: `300000` (5 minutes)
- `NEXT_PUBLIC_AUTO_REFRESH`: `true`

#### 5. Custom Domain (Optional)

1. Go to project settings in Vercel
2. Navigate to "Domains"
3. Add custom domain (e.g., `dashboard.yourcompany.com`)
4. Configure DNS records as instructed

### Data Deployment Strategy

**Option 1: Include Data in Build**

- Copy test results to `public/` directory during build
- Serve as static file
- Simple but requires rebuild for data updates

**Option 2: External Data Source (Recommended)**

- Store test results in external location (Azure Blob, S3, etc.)
- API route fetches from external source
- No rebuild needed for data updates

**Option 3: CI/CD Pipeline**

- CI/CD pipeline uploads test results to Vercel
- Use Vercel CLI or API to update data
- Automated data updates after test runs

### CI/CD Integration

**Example GitHub Actions Workflow:**

```yaml
name: Deploy Test Dashboard

on:
  push:
    branches: [main]
  workflow_dispatch:

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Deploy to Vercel
        uses: amondnet/vercel-action@v20
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.ORG_ID }}
          vercel-project-id: ${{ secrets.PROJECT_ID }}
          working-directory: ./qa-metrics-dashboard/frontend
```

### Monitoring and Analytics

**Vercel Analytics:**

- Enable in project settings
- Track page views, user sessions
- Monitor performance metrics

**Error Tracking:**

- Integrate Sentry for error tracking
- Monitor API route errors
- Track client-side errors

---

## 8. Implementation Roadmap

### Phase 1: Foundation (Core Dashboard)

- [ ] Initialize Next.js project with TypeScript and Tailwind
- [ ] Set up shadcn/ui components
- [ ] Create API route for test results
- [ ] Build SummaryCards component
- [ ] Build StatusChart component
- [ ] Implement basic dashboard layout

### Phase 2: Enhanced Visualizations

- [ ] Build TestTypeBreakdown component
- [ ] Build VersionBreakdown component
- [ ] Build TestTable component
- [ ] Add filtering and sorting
- [ ] Implement responsive design

### Phase 3: Polish and Optimization

- [ ] Add dark mode support
- [ ] Implement data caching
- [ ] Add loading states
- [ ] Add error handling
- [ ] Optimize performance

### Phase 4: Deployment

- [ ] Configure Vercel deployment
- [ ] Set up CI/CD pipeline
- [ ] Configure custom domain
- [ ] Set up monitoring
- [ ] Document deployment process

---

## 9. Security Considerations

### Current Risk Assessment

**Low Risk:**

- Internal dashboard (not public-facing)
- No user authentication required
- No sensitive data in test results
- Read-only access

**Recommended Security Measures:**

1. **Access Control (Optional)**
   - Add Vercel password protection
   - Implement basic auth if needed
   - Use Vercel Edge Middleware for IP whitelisting

2. **Data Validation**
   - Validate JSON structure in API route
   - Sanitize data before display
   - Handle malformed data gracefully

3. **Rate Limiting**
   - Implement rate limiting on API routes
   - Prevent abuse of refresh functionality

4. **HTTPS Only**
   - Enforce HTTPS in production
   - Vercel provides automatic SSL

---

## 10. Future Enhancements

### Potential Features

1. **Historical Data**
   - Store test results over time
   - Show trends and patterns
   - Compare test runs

2. **Test Details View**
   - Drill down into individual test failures
   - Show error messages and stack traces
   - Link to test source code

3. **Export Functionality**
   - Export results as PDF
   - Export as CSV/Excel
   - Shareable report links

4. **Notifications**
   - Email alerts for test failures
   - Slack/Teams integration
   - Webhook notifications

5. **Multi-Environment Support**
   - Switch between dev/sit/uat/prod results
   - Compare environments
   - Environment-specific dashboards

6. **Advanced Filtering**
   - Filter by test tags
   - Filter by test suite
   - Custom date ranges

---

## 11. Summary

This architecture provides a simple, modern, and maintainable solution for displaying test results. Key advantages:

- **Simple:** No backend required, uses Next.js API routes
- **Fast:** Server-side rendering and edge caching
- **Modern:** Built with latest React and Next.js features
- **Deployable:** Zero-config deployment to Vercel
- **Maintainable:** Clean component architecture with TypeScript
- **Scalable:** Can easily add features as needed

The dashboard will provide immediate visibility into test execution results, helping teams quickly identify issues and track test quality over time.
