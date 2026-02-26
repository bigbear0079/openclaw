import type { EryuanClawConfig } from "./config.js";

export function ensurePluginAllowlisted(cfg: EryuanClawConfig, pluginId: string): EryuanClawConfig {
  const allow = cfg.plugins?.allow;
  if (!Array.isArray(allow) || allow.includes(pluginId)) {
    return cfg;
  }
  return {
    ...cfg,
    plugins: {
      ...cfg.plugins,
      allow: [...allow, pluginId],
    },
  };
}
