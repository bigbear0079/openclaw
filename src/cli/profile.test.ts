import path from "node:path";
import { describe, expect, it } from "vitest";
import { formatCliCommand } from "./command-format.js";
import { applyCliProfileEnv, parseCliProfileArgs } from "./profile.js";

describe("parseCliProfileArgs", () => {
  it("leaves gateway --dev for subcommands", () => {
    const res = parseCliProfileArgs([
      "node",
      "eryuanclaw",
      "gateway",
      "--dev",
      "--allow-unconfigured",
    ]);
    if (!res.ok) {
      throw new Error(res.error);
    }
    expect(res.profile).toBeNull();
    expect(res.argv).toEqual(["node", "eryuanclaw", "gateway", "--dev", "--allow-unconfigured"]);
  });

  it("still accepts global --dev before subcommand", () => {
    const res = parseCliProfileArgs(["node", "eryuanclaw", "--dev", "gateway"]);
    if (!res.ok) {
      throw new Error(res.error);
    }
    expect(res.profile).toBe("dev");
    expect(res.argv).toEqual(["node", "eryuanclaw", "gateway"]);
  });

  it("parses --profile value and strips it", () => {
    const res = parseCliProfileArgs(["node", "eryuanclaw", "--profile", "work", "status"]);
    if (!res.ok) {
      throw new Error(res.error);
    }
    expect(res.profile).toBe("work");
    expect(res.argv).toEqual(["node", "eryuanclaw", "status"]);
  });

  it("rejects missing profile value", () => {
    const res = parseCliProfileArgs(["node", "eryuanclaw", "--profile"]);
    expect(res.ok).toBe(false);
  });

  it.each([
    ["--dev first", ["node", "eryuanclaw", "--dev", "--profile", "work", "status"]],
    ["--profile first", ["node", "eryuanclaw", "--profile", "work", "--dev", "status"]],
  ])("rejects combining --dev with --profile (%s)", (_name, argv) => {
    const res = parseCliProfileArgs(argv);
    expect(res.ok).toBe(false);
  });
});

describe("applyCliProfileEnv", () => {
  it("fills env defaults for dev profile", () => {
    const env: Record<string, string | undefined> = {};
    applyCliProfileEnv({
      profile: "dev",
      env,
      homedir: () => "/home/peter",
    });
    const expectedStateDir = path.join(path.resolve("/home/peter"), ".eryuanclaw-dev");
    expect(env.ERYUANCLAW_PROFILE).toBe("dev");
    expect(env.ERYUANCLAW_STATE_DIR).toBe(expectedStateDir);
    expect(env.ERYUANCLAW_CONFIG_PATH).toBe(path.join(expectedStateDir, "eryuanclaw.json"));
    expect(env.ERYUANCLAW_GATEWAY_PORT).toBe("19001");
  });

  it("does not override explicit env values", () => {
    const env: Record<string, string | undefined> = {
      ERYUANCLAW_STATE_DIR: "/custom",
      ERYUANCLAW_GATEWAY_PORT: "19099",
    };
    applyCliProfileEnv({
      profile: "dev",
      env,
      homedir: () => "/home/peter",
    });
    expect(env.ERYUANCLAW_STATE_DIR).toBe("/custom");
    expect(env.ERYUANCLAW_GATEWAY_PORT).toBe("19099");
    expect(env.ERYUANCLAW_CONFIG_PATH).toBe(path.join("/custom", "eryuanclaw.json"));
  });

  it("uses ERYUANCLAW_HOME when deriving profile state dir", () => {
    const env: Record<string, string | undefined> = {
      ERYUANCLAW_HOME: "/srv/eryuanclaw-home",
      HOME: "/home/other",
    };
    applyCliProfileEnv({
      profile: "work",
      env,
      homedir: () => "/home/fallback",
    });

    const resolvedHome = path.resolve("/srv/eryuanclaw-home");
    expect(env.ERYUANCLAW_STATE_DIR).toBe(path.join(resolvedHome, ".eryuanclaw-work"));
    expect(env.ERYUANCLAW_CONFIG_PATH).toBe(
      path.join(resolvedHome, ".eryuanclaw-work", "eryuanclaw.json"),
    );
  });
});

describe("formatCliCommand", () => {
  it.each([
    {
      name: "no profile is set",
      cmd: "eryuanclaw doctor --fix",
      env: {},
      expected: "eryuanclaw doctor --fix",
    },
    {
      name: "profile is default",
      cmd: "eryuanclaw doctor --fix",
      env: { ERYUANCLAW_PROFILE: "default" },
      expected: "eryuanclaw doctor --fix",
    },
    {
      name: "profile is Default (case-insensitive)",
      cmd: "eryuanclaw doctor --fix",
      env: { ERYUANCLAW_PROFILE: "Default" },
      expected: "eryuanclaw doctor --fix",
    },
    {
      name: "profile is invalid",
      cmd: "eryuanclaw doctor --fix",
      env: { ERYUANCLAW_PROFILE: "bad profile" },
      expected: "eryuanclaw doctor --fix",
    },
    {
      name: "--profile is already present",
      cmd: "eryuanclaw --profile work doctor --fix",
      env: { ERYUANCLAW_PROFILE: "work" },
      expected: "eryuanclaw --profile work doctor --fix",
    },
    {
      name: "--dev is already present",
      cmd: "eryuanclaw --dev doctor",
      env: { ERYUANCLAW_PROFILE: "dev" },
      expected: "eryuanclaw --dev doctor",
    },
  ])("returns command unchanged when $name", ({ cmd, env, expected }) => {
    expect(formatCliCommand(cmd, env)).toBe(expected);
  });

  it("inserts --profile flag when profile is set", () => {
    expect(formatCliCommand("eryuanclaw doctor --fix", { ERYUANCLAW_PROFILE: "work" })).toBe(
      "eryuanclaw --profile work doctor --fix",
    );
  });

  it("trims whitespace from profile", () => {
    expect(formatCliCommand("eryuanclaw doctor --fix", { ERYUANCLAW_PROFILE: "  jberyuanclaw  " })).toBe(
      "eryuanclaw --profile jberyuanclaw doctor --fix",
    );
  });

  it("handles command with no args after eryuanclaw", () => {
    expect(formatCliCommand("eryuanclaw", { ERYUANCLAW_PROFILE: "test" })).toBe(
      "eryuanclaw --profile test",
    );
  });

  it("handles pnpm wrapper", () => {
    expect(formatCliCommand("pnpm eryuanclaw doctor", { ERYUANCLAW_PROFILE: "work" })).toBe(
      "pnpm eryuanclaw --profile work doctor",
    );
  });
});
