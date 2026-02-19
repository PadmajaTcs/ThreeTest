# QA Metrics Dashboard

A modern, responsive test results dashboard built with Next.js 16, TypeScript, and Tailwind CSS. The dashboard visualizes API test execution results with metrics, charts, and detailed breakdowns.

## Quick Start

```bash
# Navigate to the frontend directory
cd qa-metrics-dashboard/frontend

# Install dependencies
npm install

# Start the development server
npm run dev

# Open http://localhost:3000 in your browser
```

## Features

- **Summary Cards**: Display overall test metrics (total, passed, failed, skipped, timed out, interrupted, pass rate)
- **Test Type Breakdown**: View test results by type (security, functional, other)
- **API Version Breakdown**: Analyze test results by API version (v2, v3, v4, unversioned)
- **Status Chart**: Interactive pie chart showing test status distribution
- **Test Table**: Filterable table with individual test results
- **Auto-refresh**: Data refreshes every minute automatically
- **Responsive Design**: Works seamlessly on desktop, tablet, and mobile devices

## Tech Stack

- **Framework**: Next.js 16.1.6 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS 4
- **Charts**: Recharts
- **Icons**: Lucide React
- **Data Fetching**: SWR
- **Utilities**: clsx, tailwind-merge

## Prerequisites

- Node.js 18+ (LTS version recommended)
- npm, yarn, or pnpm

## Installation

1. Navigate to the frontend directory:

   ```bash
   cd qa-metrics-dashboard/frontend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

## Running Locally

1. Start the development server:

   ```bash
   npm run dev
   ```

2. Open your browser and navigate to:
   ```
   http://localhost:3000
   ```

The dashboard will automatically load test results from the API route at `/api/test-results`.

## Test Results Data

The dashboard reads test results from the Playwright JSON output file. The data flow works as follows:

1. **Source**: Test results are generated at `../../API/API-Tests/test-results/e2e-json-results.json`
2. **Copy**: A copy script moves the results to `public/data/test-results.json`
3. **API Route**: The dashboard API reads from `public/data/test-results.json`
4. **Display**: The dashboard displays the parsed and formatted data

### Copy Script

A copy script is provided to automatically copy test results to the public directory:

```bash
# Run the copy script manually
npm run copy-results
```

The script handles cases where the source file doesn't exist by creating an empty test results structure.

### Automatic Copying

The copy script is automatically run before:

- Starting the development server (`npm run dev`)
- Building the project (`npm run build`)

This ensures the dashboard always has the latest test results available.

## Project Structure

```
frontend/
├── app/
│   ├── api/
│   │   └── test-results/
│   │       └── route.ts          # API route serving test results
│   ├── layout.tsx                 # Root layout
│   ├── page.tsx                  # Dashboard home page
│   └── globals.css               # Global styles
├── components/
│   └── dashboard/
│       ├── SummaryCards.tsx       # Overall metrics cards
│       ├── TestTypeBreakdown.tsx  # Test type breakdown
│       ├── VersionBreakdown.tsx   # API version breakdown
│       ├── StatusChart.tsx        # Status pie chart
│       └── TestTable.tsx         # Test results table
├── lib/
│   ├── types.ts                  # TypeScript type definitions
│   └── data-parser.ts            # Test results parser
├── public/
│   └── data/                     # Test results data directory
│       └── test-results.json     # Copied test results file
├── scripts/
│   └── copy-test-results.ts      # Script to copy test results
├── .vercelignore                 # Vercel deployment ignore file
├── vercel.json                   # Vercel configuration
├── package.json
├── tsconfig.json
├── next.config.ts
└── postcss.config.mjs
```

## Building for Production

1. Build the application:

   ```bash
   npm run build
   ```

2. Start the production server:
   ```bash
   npm start
   ```

## Deployment to Vercel

The QA Metrics Dashboard can be deployed to Vercel using several methods:

### 1. Using npm Scripts

```bash
# Install Vercel CLI (if not already installed)
npm install -g vercel

# Log in to Vercel
vercel login

# Deploy to production
npm run vercel:deploy:production

# Deploy from CI
npm run deploy:ci:prod
```

### 3. Using GitHub Actions (CI/CD)

A GitHub Actions workflow is configured to automatically deploy the dashboard.

#### Workflow Features

- **Automatic deployment on push to main branch** (staging environment)
- **Manual deployment via workflow dispatch** (select environment)
- **Deployment URL in PR comments**
- **Artifact storage for deployment information**
- **Environment-specific configuration**

#### Required GitHub Secrets

Add these secrets to your repository:

- `VERCEL_TOKEN`: Vercel personal access token (create at https://vercel.com/account/tokens)
- `VERCEL_ORG_ID`: Vercel organization ID (find in Vercel dashboard)
- `VERCEL_PROJECT_ID`: Vercel project ID (find in Vercel dashboard)

#### Triggering a Deployment

1. Push to the `main` branch (automatically deploys to staging)
2. Go to "Actions" tab → "Deploy QA Metrics Dashboard" → "Run workflow"
3. Select environment and click "Run workflow"

### 4. Using Vercel Dashboard

1. Push your code to a Git repository (GitHub, GitLab, or Bitbucket)
2. Log in to [Vercel](https://vercel.com) and click "Add New Project"
3. Import your repository
4. Configure the project:
   - **Framework Preset**: Next.js
   - **Root Directory**: `qa-metrics-dashboard/frontend`
   - **Build Command**: `npm run build`
   - **Output Directory**: `.next`
5. Click "Deploy"

### Vercel Configuration

The project includes a [`vercel.json`](vercel.json) configuration file with:

```json
{
  "buildCommand": "npm run build",
  "outputDirectory": ".next",
  "framework": "nextjs",
  "regions": ["iad1"],
  "env": {
    "NODE_ENV": {
      "development": "development",
      "preview": "staging",
      "production": "production"
    }
  },
  "buildEnv": {
    "NEXT_PUBLIC_API_URL": {
      "development": "/api",
      "preview": "/api",
      "production": "/api"
    }
  },
  "headers": [
    {
      "source": "/(.*)",
      "headers": [
        {
          "key": "Cache-Control",
          "value": "public, max-age=0, must-revalidate"
        }
      ]
    }
  ],
  "functions": {
    "app/api/**/*": {
      "memory": 1024,
      "maxDuration": 30
    }
  }
}
```

### Pipeline Integration

#### Azure DevOps

The Azure DevOps pipeline automatically copies test results to the dashboard's public directory after each test run. See [`API/.pipelines/tests/base-azure-pipeline.yml`](../../API/.pipelines/tests/base-azure-pipeline.yml) for details.

#### GitHub Actions

The included workflow handles deployment automatically. For PRs, a comment will be added with the deployment URL.

### Important Notes

- **Test Results**: The dashboard reads test results from `public/data/test-results.json`, which is bundled during the build process
- **API Routes**: Next.js API routes become serverless functions on Vercel
- **Auto-refresh**: The dashboard auto-refreshes every minute when deployed
- **Caching**: Cache-control headers ensure fresh content is delivered
- **Regions**: Deployment defaults to US East (iad1)

### Troubleshooting

#### Deployment Failures

1. Check Vercel logs in the dashboard
2. Verify secrets are correctly set (for GitHub Actions)
3. Ensure VERCEL_TOKEN has appropriate permissions
4. Check that test results file exists

#### Authentication Issues

```bash
# Re-authenticate Vercel CLI
vercel login

# Check authentication status
vercel whoami
```

#### Environment Variables

```bash
# List existing environment variables
vercel env list

# Add new environment variable
vercel env add NEXT_PUBLIC_API_URL production
```

## Development

### Available Scripts

- `npm run copy-results` - Copy test results from API/API-Tests to public/data directory
- `npm run dev` - Start development server (automatically copies test results first)
- `npm run build` - Build for production (automatically copies test results first)
- `npm start` - Start production server
- `npm run lint` - Run ESLint

### Adding New Components

1. Create a new component file in `components/dashboard/`:

   ```tsx
   export default function MyComponent({ props }) {
     return <div>...</div>;
   }
   ```

2. Import and use it in `app/page.tsx`:
   ```tsx
   import MyComponent from "@/components/dashboard/MyComponent";
   ```

### Modifying the API Route

The API route is located at `app/api/test-results/route.ts`. You can modify it to:

- Change the data source
- Add authentication
- Implement caching
- Transform data differently

## Troubleshooting

### Test Results Not Found

If you see "No Test Results Found" error:

1. Make sure tests have been run: `cd ../../API/API-Tests && npm run test`
2. Verify the test results file exists at `API/API-Tests/test-results/e2e-json-results.json`
3. Run the copy script manually: `npm run copy-results`
4. Check that the file exists at `public/data/test-results.json`

### Build Errors

If you encounter build errors:

1. Clear the Next.js cache: `rm -rf .next`
2. Reinstall dependencies: `rm -rf node_modules && npm install`
3. Try building again: `npm run build`

### TypeScript Errors

If you see TypeScript errors:

1. Make sure all dependencies are installed
2. Check that `tsconfig.json` is properly configured
3. Run `npm run lint` to see detailed error messages

## License

This project is part of the BMS DevOps repository.

## Support

For issues or questions, please refer to the main project documentation or contact the development team.
