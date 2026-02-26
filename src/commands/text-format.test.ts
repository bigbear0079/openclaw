import { describe, expect, it } from "vitest";
import { shortenText } from "./text-format.js";

describe("shortenText", () => {
  it("returns original text when it fits", () => {
    expect(shortenText("eryuanclaw", 16)).toBe("eryuanclaw");
  });

  it("truncates and appends ellipsis when over limit", () => {
    expect(shortenText("eryuanclaw-status-output", 10)).toBe("eryuanclaw-…");
  });

  it("counts multi-byte characters correctly", () => {
    expect(shortenText("hello🙂world", 7)).toBe("hello🙂…");
  });
});
