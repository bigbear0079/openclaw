import type { EryuanClawConfig } from "../../config/config.js";

export function makeModelFallbackCfg(overrides: Partial<EryuanClawConfig> = {}): EryuanClawConfig {
  return {
    agents: {
      defaults: {
        model: {
          primary: "openai/gpt-4.1-mini",
          fallbacks: ["anthropic/claude-haiku-3-5"],
        },
      },
    },
    ...overrides,
  } as EryuanClawConfig;
}
