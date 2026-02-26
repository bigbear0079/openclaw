import { describe, expect, it } from "vitest";
import { resolveIrcInboundTarget } from "./monitor.js";

describe("irc monitor inbound target", () => {
  it("keeps channel target for group messages", () => {
    expect(
      resolveIrcInboundTarget({
        target: "#eryuanclaw",
        senderNick: "alice",
      }),
    ).toEqual({
      isGroup: true,
      target: "#eryuanclaw",
      rawTarget: "#eryuanclaw",
    });
  });

  it("maps DM target to sender nick and preserves raw target", () => {
    expect(
      resolveIrcInboundTarget({
        target: "eryuanclaw-bot",
        senderNick: "alice",
      }),
    ).toEqual({
      isGroup: false,
      target: "alice",
      rawTarget: "eryuanclaw-bot",
    });
  });

  it("falls back to raw target when sender nick is empty", () => {
    expect(
      resolveIrcInboundTarget({
        target: "eryuanclaw-bot",
        senderNick: " ",
      }),
    ).toEqual({
      isGroup: false,
      target: "eryuanclaw-bot",
      rawTarget: "eryuanclaw-bot",
    });
  });
});
