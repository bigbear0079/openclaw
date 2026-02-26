export const DEFAULT_BRAND_NAME = "EryuanClaw" as const;
export const BRAND_NAME_ENV_KEY = "ERYUANCLAW_BRAND_NAME" as const;

export function resolveBrandName(env: NodeJS.ProcessEnv = process.env): string {
  const raw = env[BRAND_NAME_ENV_KEY];
  if (typeof raw !== "string") {
    return DEFAULT_BRAND_NAME;
  }
  const trimmed = raw.trim();
  return trimmed.length > 0 ? trimmed : DEFAULT_BRAND_NAME;
}

export function replaceDefaultBrandText(
  text: string,
  env: NodeJS.ProcessEnv = process.env,
): string {
  return text.replaceAll(DEFAULT_BRAND_NAME, resolveBrandName(env));
}
