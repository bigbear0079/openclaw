import { describe, expect, it } from "vitest";
import {
  BRAND_NAME_ENV_KEY,
  DEFAULT_BRAND_NAME,
  replaceDefaultBrandText,
  resolveBrandName,
} from "./branding.js";

describe("resolveBrandName", () => {
  it("returns default when env is missing", () => {
    expect(resolveBrandName({})).toBe(DEFAULT_BRAND_NAME);
  });

  it("returns default when env value is empty", () => {
    expect(resolveBrandName({ [BRAND_NAME_ENV_KEY]: "   " })).toBe(DEFAULT_BRAND_NAME);
  });

  it("returns configured brand name", () => {
    expect(resolveBrandName({ [BRAND_NAME_ENV_KEY]: "二元CLAW" })).toBe("二元CLAW");
  });
});

describe("replaceDefaultBrandText", () => {
  it("replaces default EryuanClaw text when brand is configured", () => {
    const result = replaceDefaultBrandText("Welcome to EryuanClaw", {
      [BRAND_NAME_ENV_KEY]: "二元CLAW",
    });
    expect(result).toBe("Welcome to 二元CLAW");
  });
});
