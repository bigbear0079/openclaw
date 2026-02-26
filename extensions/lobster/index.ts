import type {
  AnyAgentTool,
  EryuanClawPluginApi,
  EryuanClawPluginToolFactory,
} from "../../src/plugins/types.js";
import { createLobsterTool } from "./src/lobster-tool.js";

export default function register(api: EryuanClawPluginApi) {
  api.registerTool(
    ((ctx) => {
      if (ctx.sandboxed) {
        return null;
      }
      return createLobsterTool(api) as AnyAgentTool;
    }) as EryuanClawPluginToolFactory,
    { optional: true },
  );
}
