import type { EryuanClawPluginApi } from "eryuanclaw/plugin-sdk";
import { emptyPluginConfigSchema } from "eryuanclaw/plugin-sdk";
import { createDiagnosticsOtelService } from "./src/service.js";

const plugin = {
  id: "diagnostics-otel",
  name: "Diagnostics OpenTelemetry",
  description: "Export diagnostics events to OpenTelemetry",
  configSchema: emptyPluginConfigSchema(),
  register(api: EryuanClawPluginApi) {
    api.registerService(createDiagnosticsOtelService());
  },
};

export default plugin;
