import type { EryuanClawPluginApi } from "eryuanclaw/plugin-sdk";
import { emptyPluginConfigSchema } from "eryuanclaw/plugin-sdk";
import { createSynologyChatPlugin } from "./src/channel.js";
import { setSynologyRuntime } from "./src/runtime.js";

const plugin = {
  id: "synology-chat",
  name: "Synology Chat",
  description: "Native Synology Chat channel plugin for EryuanClaw",
  configSchema: emptyPluginConfigSchema(),
  register(api: EryuanClawPluginApi) {
    setSynologyRuntime(api.runtime);
    api.registerChannel({ plugin: createSynologyChatPlugin() });
  },
};

export default plugin;
