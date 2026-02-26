import { describe, expect, it } from "vitest";
import {
  buildParseArgv,
  getFlagValue,
  getCommandPath,
  getPrimaryCommand,
  getPositiveIntFlagValue,
  getVerboseFlag,
  hasHelpOrVersion,
  hasFlag,
  shouldMigrateState,
  shouldMigrateStateFromPath,
} from "./argv.js";

describe("argv helpers", () => {
  it.each([
    {
      name: "help flag",
      argv: ["node", "eryuanclaw", "--help"],
      expected: true,
    },
    {
      name: "version flag",
      argv: ["node", "eryuanclaw", "-V"],
      expected: true,
    },
    {
      name: "normal command",
      argv: ["node", "eryuanclaw", "status"],
      expected: false,
    },
    {
      name: "root -v alias",
      argv: ["node", "eryuanclaw", "-v"],
      expected: true,
    },
    {
      name: "root -v alias with profile",
      argv: ["node", "eryuanclaw", "--profile", "work", "-v"],
      expected: true,
    },
    {
      name: "root -v alias with log-level",
      argv: ["node", "eryuanclaw", "--log-level", "debug", "-v"],
      expected: true,
    },
    {
      name: "subcommand -v should not be treated as version",
      argv: ["node", "eryuanclaw", "acp", "-v"],
      expected: false,
    },
    {
      name: "root -v alias with equals profile",
      argv: ["node", "eryuanclaw", "--profile=work", "-v"],
      expected: true,
    },
    {
      name: "subcommand path after global root flags should not be treated as version",
      argv: ["node", "eryuanclaw", "--dev", "skills", "list", "-v"],
      expected: false,
    },
  ])("detects help/version flags: $name", ({ argv, expected }) => {
    expect(hasHelpOrVersion(argv)).toBe(expected);
  });

  it.each([
    {
      name: "single command with trailing flag",
      argv: ["node", "eryuanclaw", "status", "--json"],
      expected: ["status"],
    },
    {
      name: "two-part command",
      argv: ["node", "eryuanclaw", "agents", "list"],
      expected: ["agents", "list"],
    },
    {
      name: "terminator cuts parsing",
      argv: ["node", "eryuanclaw", "status", "--", "ignored"],
      expected: ["status"],
    },
  ])("extracts command path: $name", ({ argv, expected }) => {
    expect(getCommandPath(argv, 2)).toEqual(expected);
  });

  it.each([
    {
      name: "returns first command token",
      argv: ["node", "eryuanclaw", "agents", "list"],
      expected: "agents",
    },
    {
      name: "returns null when no command exists",
      argv: ["node", "eryuanclaw"],
      expected: null,
    },
  ])("returns primary command: $name", ({ argv, expected }) => {
    expect(getPrimaryCommand(argv)).toBe(expected);
  });

  it.each([
    {
      name: "detects flag before terminator",
      argv: ["node", "eryuanclaw", "status", "--json"],
      flag: "--json",
      expected: true,
    },
    {
      name: "ignores flag after terminator",
      argv: ["node", "eryuanclaw", "--", "--json"],
      flag: "--json",
      expected: false,
    },
  ])("parses boolean flags: $name", ({ argv, flag, expected }) => {
    expect(hasFlag(argv, flag)).toBe(expected);
  });

  it.each([
    {
      name: "value in next token",
      argv: ["node", "eryuanclaw", "status", "--timeout", "5000"],
      expected: "5000",
    },
    {
      name: "value in equals form",
      argv: ["node", "eryuanclaw", "status", "--timeout=2500"],
      expected: "2500",
    },
    {
      name: "missing value",
      argv: ["node", "eryuanclaw", "status", "--timeout"],
      expected: null,
    },
    {
      name: "next token is another flag",
      argv: ["node", "eryuanclaw", "status", "--timeout", "--json"],
      expected: null,
    },
    {
      name: "flag appears after terminator",
      argv: ["node", "eryuanclaw", "--", "--timeout=99"],
      expected: undefined,
    },
  ])("extracts flag values: $name", ({ argv, expected }) => {
    expect(getFlagValue(argv, "--timeout")).toBe(expected);
  });

  it("parses verbose flags", () => {
    expect(getVerboseFlag(["node", "eryuanclaw", "status", "--verbose"])).toBe(true);
    expect(getVerboseFlag(["node", "eryuanclaw", "status", "--debug"])).toBe(false);
    expect(getVerboseFlag(["node", "eryuanclaw", "status", "--debug"], { includeDebug: true })).toBe(
      true,
    );
  });

  it.each([
    {
      name: "missing flag",
      argv: ["node", "eryuanclaw", "status"],
      expected: undefined,
    },
    {
      name: "missing value",
      argv: ["node", "eryuanclaw", "status", "--timeout"],
      expected: null,
    },
    {
      name: "valid positive integer",
      argv: ["node", "eryuanclaw", "status", "--timeout", "5000"],
      expected: 5000,
    },
    {
      name: "invalid integer",
      argv: ["node", "eryuanclaw", "status", "--timeout", "nope"],
      expected: undefined,
    },
  ])("parses positive integer flag values: $name", ({ argv, expected }) => {
    expect(getPositiveIntFlagValue(argv, "--timeout")).toBe(expected);
  });

  it("builds parse argv from raw args", () => {
    const cases = [
      {
        rawArgs: ["node", "eryuanclaw", "status"],
        expected: ["node", "eryuanclaw", "status"],
      },
      {
        rawArgs: ["node-22", "eryuanclaw", "status"],
        expected: ["node-22", "eryuanclaw", "status"],
      },
      {
        rawArgs: ["node-22.2.0.exe", "eryuanclaw", "status"],
        expected: ["node-22.2.0.exe", "eryuanclaw", "status"],
      },
      {
        rawArgs: ["node-22.2", "eryuanclaw", "status"],
        expected: ["node-22.2", "eryuanclaw", "status"],
      },
      {
        rawArgs: ["node-22.2.exe", "eryuanclaw", "status"],
        expected: ["node-22.2.exe", "eryuanclaw", "status"],
      },
      {
        rawArgs: ["/usr/bin/node-22.2.0", "eryuanclaw", "status"],
        expected: ["/usr/bin/node-22.2.0", "eryuanclaw", "status"],
      },
      {
        rawArgs: ["nodejs", "eryuanclaw", "status"],
        expected: ["nodejs", "eryuanclaw", "status"],
      },
      {
        rawArgs: ["node-dev", "eryuanclaw", "status"],
        expected: ["node", "eryuanclaw", "node-dev", "eryuanclaw", "status"],
      },
      {
        rawArgs: ["eryuanclaw", "status"],
        expected: ["node", "eryuanclaw", "status"],
      },
      {
        rawArgs: ["bun", "src/entry.ts", "status"],
        expected: ["bun", "src/entry.ts", "status"],
      },
    ] as const;

    for (const testCase of cases) {
      const parsed = buildParseArgv({
        programName: "eryuanclaw",
        rawArgs: [...testCase.rawArgs],
      });
      expect(parsed).toEqual([...testCase.expected]);
    }
  });

  it("builds parse argv from fallback args", () => {
    const fallbackArgv = buildParseArgv({
      programName: "eryuanclaw",
      fallbackArgv: ["status"],
    });
    expect(fallbackArgv).toEqual(["node", "eryuanclaw", "status"]);
  });

  it("decides when to migrate state", () => {
    const nonMutatingArgv = [
      ["node", "eryuanclaw", "status"],
      ["node", "eryuanclaw", "health"],
      ["node", "eryuanclaw", "sessions"],
      ["node", "eryuanclaw", "config", "get", "update"],
      ["node", "eryuanclaw", "config", "unset", "update"],
      ["node", "eryuanclaw", "models", "list"],
      ["node", "eryuanclaw", "models", "status"],
      ["node", "eryuanclaw", "memory", "status"],
      ["node", "eryuanclaw", "agent", "--message", "hi"],
    ] as const;
    const mutatingArgv = [
      ["node", "eryuanclaw", "agents", "list"],
      ["node", "eryuanclaw", "message", "send"],
    ] as const;

    for (const argv of nonMutatingArgv) {
      expect(shouldMigrateState([...argv])).toBe(false);
    }
    for (const argv of mutatingArgv) {
      expect(shouldMigrateState([...argv])).toBe(true);
    }
  });

  it.each([
    { path: ["status"], expected: false },
    { path: ["config", "get"], expected: false },
    { path: ["models", "status"], expected: false },
    { path: ["agents", "list"], expected: true },
  ])("reuses command path for migrate state decisions: $path", ({ path, expected }) => {
    expect(shouldMigrateStateFromPath(path)).toBe(expected);
  });
});
