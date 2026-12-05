# Cubesolve

A Claude plugin that solves your real, scrambled 3×3 puzzle from a chat. Tell Claude the colors on each of the six faces, or send a photo of each, check what it read, and get moves that really solve the puzzle in your hands. You also get two links into the [cubesolve.xyz](https://www.cubesolve.xyz) app: one that opens your exact puzzle in 3D and steps through a solution there, and one that teaches you the beginner's method on your own scramble, one explained step at a time.

## What's in it

- **A skill** (`skills/solve-3x3`) that tells Claude how to help: how you hold the puzzle and in what order to give the faces, reading typed colors or photos, always showing you what it read so you can correct it before solving, explaining the move notation, and what to do when a state can't be solved or you lose your place.
- **A connector** (`.mcp.json`) to the cubesolve MCP server at `https://www.cubesolve.xyz/mcp`, with one read-only tool, `solve_3x3`. Claude never makes up moves: every solution comes from that tool. It needs no account and no key.

Only the 3×3 for now. For a 2×2, 4×4, 5×5, Pyraminx, Skewb, Square-1 and more, use the app at [cubesolve.xyz](https://www.cubesolve.xyz) directly.

## Install

In Claude, add the plugin (or upload this folder as a zip), then connect its **cubesolve** connector when asked: no sign-in is needed. Then say something like "my cube is scrambled, can you help me solve it?".

In Claude Code, add this repo as a marketplace and install the plugin from it:

```
/plugin marketplace add phivk/cubesolve-plugin
/plugin install cubesolve@cubesolve
```

## Privacy: what is sent and kept

- **Sent**: when Claude calls the tool, only the colors of the 54 stickers (as letters such as `W` and `G`) go to `https://www.cubesolve.xyz/mcp`. Your photos and your messages are not sent to it; Claude reads the photos in your chat and sends the colors.
- **Returned**: the moves, or what's wrong with the state, and links that carry the same 54 colors.
- **Kept**: nothing. There are no accounts, and the server stores no states. The host (Vercel) keeps its standard request logs (time, address, request size), as for any website.
- The links open the app in your browser; the app keeps your puzzle in your browser's own storage, not on a server.

## License

MIT: see [LICENSE](LICENSE).
