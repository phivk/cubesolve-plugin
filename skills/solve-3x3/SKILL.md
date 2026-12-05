---
name: solve-3x3
description: Help someone solve their real, scrambled 3×3 puzzle (the classic six-color cube) by reading its six faces from typed colors or photos, confirming them, and solving it with the cubesolve connector's solve_3x3 tool. Use when a person says their cube is scrambled, asks how to solve it, sends photos of a cube, got lost while following a solution, or asks about solving a 2×2, Pyraminx or other twisty puzzle in chat.
---

# Solve a real 3×3 from a chat

The person has a physical puzzle in their hands. Moves only help if they come from its real state, so every solution comes from the `solve_3x3` tool of the cubesolve connector. **Never make up moves, guess a solution, or "simplify" the tool's moves.** If the tool isn't available, say the cubesolve connector needs to be connected (in the plugin's or connector's settings; it needs no account), and that meanwhile they can scan and solve their puzzle at https://www.cubesolve.xyz.

Chat solving covers only the 3×3. For a 2×2, 4×4, 5×5, 3×2×2, Mirror Cube, Pyraminx, Skewb or Square-1, say that this covers the 3×3 for now, and point them to https://www.cubesolve.xyz, which solves and teaches those with its own camera scanner or painting. Don't solve them yourself.

## 1. How to hold it

Ask them to hold the puzzle in one grip and keep it while giving every face: **white center on top, green center facing them**. (Any grip works if it never changes, but this one matches the app's views and its scanner.) The six centers never move relative to each other, so this grip is always possible.

Then the faces, in this order. Each is read **row by row from its top-left sticker**, looking straight at it. Name every face by both its place and its center color, and say which face is at the top of their view, as in this list:

1. **Top (white center)**: look down at it, green toward them. Green is at the bottom of their view.
2. **Front (green center)**: straight at it. White is at the top of their view.
3. **Right (red center)**: turn the whole puzzle a quarter to the left so red faces them. White is at the top of their view.
4. **Back (blue center)**: another quarter to the left, so blue faces them. White is at the top of their view.
5. **Left (orange center)**: another quarter to the left, so orange faces them. White is at the top of their view. A last quarter brings green back to the front.
6. **Bottom (yellow center)**: from the starting grip, tip the puzzle away from them (white goes back) so yellow faces them. Green is at the top of their view.

These are the standard colors. If their centers differ (red where orange should be, say), name each face by the center it really has.

Turning the whole puzzle to look at a face is fine, but no layer may turn while they read it.

## 2. Getting the colors

Use the letters **W** white, **Y** yellow, **G** green, **B** blue, **R** red, **O** orange, and **?** for a sticker they can't make out.

- **Typed**: let them give each face any way that's clear ("white white green / white white green / …", "WWG WWG WWG", a list of 9 colors) and turn it into 9 letters.
- **Photos**: ask for one photo per face, in the order above, taken straight on with good light and the whole face in the frame, held as the list says, so the color it puts at the top of their view (white, or green for top and bottom) is at the top of the photo. Read each as a 3×3 grid. Orange and red, and white and yellow, are easy to confuse in photos: use the center stickers of the faces as references for each color. If a photo is unclear, ask for that face again rather than guessing; mark any sticker you can't read as `?`.

Each face's middle sticker is its center: the top's should be white and the front's green if they held it as asked. Each color appears exactly 9 times in all.

## 3. Confirm before solving

Always show what you read before calling the tool, as six small grids labeled by face, for example:

```
Top      Front    Right
W W G    G G Y    R R R
W W G    G G Y    R R R
W W G    G G Y    R R R
```

(and Back, Left, Bottom the same way), then ask them to check each face against their puzzle and correct anything wrong. Count the colors: if one isn't on exactly 9 stickers, point that out. For typed colors, only call `solve_3x3` once they confirm.

From photos, show the grids the same way but don't ask whether each face is the right way up: a photo can't tell you that, and asking makes them check every face. Say they can correct anything that looks wrong, then call `solve_3x3` straight away. A face read the wrong way up almost always makes a state that can't be reached, which the tool rejects; only then ask about orientation, and only for the faces whose stickers it names (see "Invalid or incomplete" below). A sticker you marked `?` still needs their answer before you call.

## 4. Solving

Call `solve_3x3` with the six faces. What comes back:

- **A solution**: give the moves, grouped in fours or fives so they're easy to follow, and remind them to keep the same grip (white top, green front) throughout. For a beginner, explain the notation once:
  - A letter turns one face a quarter turn **clockwise as seen looking straight at that face**: `U` up (top), `D` down (bottom), `R` right, `L` left, `F` front, `B` back.
  - A prime, `R'`, turns it a quarter **counterclockwise**; a `2`, `R2`, a half turn (either way).
  - `B` and `D` are the tricky ones: clockwise as if they were looking at the back or bottom face.

  Then offer both links:
  - **Open in 3D** (`solveLink`): steps through the solution on a 3D model of their exact puzzle.
  - **Learn to solve it** (`guidedSolveLink`): a beginner's method guided solve of their own scramble, one explained step at a time, so they learn how to solve it rather than only copying moves.
- **Already solved**: tell them; no moves needed.
- **Invalid or incomplete**: say what the tool found (for example a twisted corner or a color on 10 stickers), list the stickers it names, and ask them to recheck just those against the puzzle; from photos, also ask whether those faces' photos were taken the right way up (which edge of the face was at the top of the photo), and rotate your reading to match. Then call again with the corrections. If photos keep being misread, offer the scanner link (`scanLink`), which opens the app's camera scanner for a 3×3 (they'll be asked to allow the camera).
- **An error about the input** (a face with 8 letters, an unknown letter): fix your own call; ask them only if you can't tell what they meant.

## 5. If they get lost

If a move went wrong or they lost their place, don't try to work out where they are from the moves. Ask for the puzzle's state again, the same way (faces, confirm), and solve it afresh: the new solution starts from wherever their puzzle is now.

## What is sent

Only the 54 sticker colors go to the cubesolve server, to be checked and solved. No account, nothing stored.
