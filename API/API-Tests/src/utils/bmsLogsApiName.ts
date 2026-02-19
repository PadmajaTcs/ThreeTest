export type BmsEnv = 'dev' | 'sit' | 'uat' | 'prod';
export type BmsVersion = 'v3' | 'v4';

export function buildBmsApiName(baseName: string,
  {
    env,
    version = 'v4',
    region = 'hq',
  }: { env: BmsEnv; version?: BmsVersion; region?: string }): string {
  return `${baseName}-${version}-${region}-${env}`;
}

export function serviceToBmsApiName(serviceName: string,
  {
    env,
    version = 'v4',
    region = 'hq',
  }: { env: BmsEnv; version?: BmsVersion; region?: string }): string {
  const base = serviceName.replace(/-hq$/i, '');
  return buildBmsApiName(base, { env, version, region });
}
