/** @type {import('next').NextConfig} */
const nextConfig = {
  // Set the correct directory for Next.js
  distDir: '.next',
  // Configure Turbopack to use the correct root
  turbopack: {
    root: process.cwd(),
  },
  // Configure webpack to resolve modules correctly
  webpack: (config, { isServer }) => {
    config.resolve.modules = [
      'node_modules',
      ...config.resolve.modules,
    ];
    return config;
  },
  // Note: transpilePackages for Tailwind CSS is no longer needed with v3
  // transpilePackages: ['tailwindcss'],
};

export default nextConfig;