import { describe, expect, it } from "vitest";
import { livePortraitAssets, livePortraitDrawings, spriteFolderOf } from "./live-portrait-assets";

describe("moving standing picture files", () => {
  it("reads the outfit's layers from its folder and the face drawings from the face folder, the drawings as WebP", () => {
    const assets = livePortraitAssets({ folder: "/a/outfit/", sprites: "/a/face/" }, ["eye0_ball"], ["face_shy", "mouth_a"]);
    expect(assets).toEqual({
      "layers.json": "/a/outfit/built/layers.json",
      "base.png": "/a/outfit/built/base.webp",
      "hairmask.png": "/a/outfit/built/hairmask.png",
      "eye0_ball.png": "/a/outfit/built/eye0_ball.webp",
      "sprites/sprites.json": "/a/face/sprites.json",
      "sprites/face_shy.png": "/a/face/face_shy.webp",
      "sprites/mouth_a.png": "/a/face/mouth_a.webp",
    });
  });

  it("takes an outfit's own face drawings from its built/sprites/, and none when it has none", () => {
    expect(spriteFolderOf("a/outfit/", "a/face/")).toBe("a/face/");
    expect(spriteFolderOf("a/outfit/", undefined)).toBe("a/outfit/built/sprites/");
    const own = livePortraitAssets({ folder: "/a/outfit/", sprites: "/a/outfit/built/sprites/" }, [], ["face_shy"]);
    expect(own["sprites/face_shy.png"]).toBe("/a/outfit/built/sprites/face_shy.webp");
    const none = livePortraitAssets({ folder: "/a/outfit/", sprites: null }, ["eye0_ball"], ["face_shy"]);
    expect(Object.keys(none)).toEqual(["layers.json", "base.png", "hairmask.png", "eye0_ball.png"]);
  });

  it("lists the served drawings (not the hair mask)", () => {
    expect(livePortraitDrawings({ folder: "a/o/", sprites: "a/f/" }, ["eye0_ball"], ["face_shy"]))
      .toEqual(["a/o/built/base.webp", "a/o/built/eye0_ball.webp", "a/f/face_shy.webp"]);
  });
});
