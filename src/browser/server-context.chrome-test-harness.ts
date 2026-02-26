import { vi } from "vitest";
import { installChromeUserDataDirHooks } from "./chrome-user-data-dir.test-harness.js";

const chromeUserDataDir = { dir: "/tmp/eryuanclaw" };
installChromeUserDataDirHooks(chromeUserDataDir);

vi.mock("./chrome.js", () => ({
  isChromeCdpReady: vi.fn(async () => true),
  isChromeReachable: vi.fn(async () => true),
  launchEryuanClawChrome: vi.fn(async () => {
    throw new Error("unexpected launch");
  }),
  resolveEryuanClawUserDataDir: vi.fn(() => chromeUserDataDir.dir),
  stopEryuanClawChrome: vi.fn(async () => {}),
}));
