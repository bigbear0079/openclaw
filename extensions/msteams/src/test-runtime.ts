import os from "node:os";
import path from "node:path";
import type { PluginRuntime } from "eryuanclaw/plugin-sdk";

export const msteamsRuntimeStub = {
  state: {
    resolveStateDir: (env: NodeJS.ProcessEnv = process.env, homedir?: () => string) => {
      const override = env.ERYUANCLAW_STATE_DIR?.trim() || env.ERYUANCLAW_STATE_DIR?.trim();
      if (override) {
        return override;
      }
      const resolvedHome = homedir ? homedir() : os.homedir();
      return path.join(resolvedHome, ".eryuanclaw");
    },
  },
} as unknown as PluginRuntime;
