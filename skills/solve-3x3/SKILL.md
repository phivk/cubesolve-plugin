---
name: solve-3x3
description: Help someone solve their real, scrambled 3×3 puzzle (the classic six-color cube) by reading its six faces from typed colors or photos, confirming them, and solving it with the cubesolve connector's solve_3x3 tool. Use when a person says their cube is scrambled, asks how to solve it, sends photos of a cube, got lost while following a solution, or asks about solving a 2×2, Pyraminx or other twisty puzzle in chat.
---

# Solve a real 3×3 from a chat

The person has a physical puzzle in their hands. Moves only help if they come from its real state, so every solution comes from the `solve_3x3` tool of the cubesolve connector. **Never make up moves, guess a solution, or "simplify" the tool's moves.** If the tool isn't available, say the cubesolve connector needs to be connected (in the plugin's or connector's settings; it needs no account), and that meanwhile they can scan and solve their puzzle at https://www.cubesolve.xyz.

Chat solving covers only the 3×3. For a 2×2, 4×4, 5×5, 3×2×2, Mirror Cube, Pyraminx, Skewb or Square-1, say that this covers the 3×3 for now, and point them to https://www.cubesolve.xyz, which solves and teaches those with its own camera scanner or painting. Don't solve them yourself.

## 1. Talk in center colors, not top and front

Assume they have never solved one and have the scrambled puzzle in their hand. Words like top, front, right and back mean nothing to them yet, and they don't know which centers sit next to which. So:

- Explain once: the sticker in the middle of each side is its **center**. Centers never move, so each one names its side: the side with the white center is **the white side**. Say it that way the first time ("the side with the green center"), then "the green side".
- Name every side by its center color, never as top, bottom, left, right, front or back.
- Say where a side should be by what they can check: which center faces them, and which center points up.

Between photos they turn the whole puzzle, never one of its layers (see section 2 for when to say so).

## 2. Guide them one side at a time

Like the app's camera scanner, give **one step per message**: say how to hold the puzzle, ask for that side, and wait for it before giving the next step. With the puzzle in one hand and the phone in the other: "facing you" means facing them and the camera. Keep the first message to two things: what a center is, and the grip. Each later tip goes in the step where it's needed: holding it by its edges so fingers don't cover the side, in the first photo request; turning the whole puzzle, never one of its layers, at the first turn.

Start by getting the grip:

> Find the white center and turn the puzzle so it points up at the ceiling. Then, keeping white up, turn it until the green center faces you.

Then the six sides, in this order. Each step says which center faces them and which center is at the top of the photo:

1. **Green**: as they hold it. White at the top of the photo.
2. **Red**: turn the side on their right to face them, spinning the whole puzzle to the left with white staying up. Red faces them, white at the top.
3. **Blue**: again, the side on their right. Blue faces them, white at the top.
4. **Orange**: once more, the side on their right. Orange faces them, white at the top.
5. **White**: turn back to green facing them, then tip the top of the puzzle toward them, so white rolls down to face them. Blue is now on top: the row of stickers touching blue is the top row.
6. **Yellow**: tip it the same way twice more: after the first tip blue faces them, after the second yellow does. Green is now on top: the row touching green is the top row.

When they're sending photos, say for both that the row touching that center goes at the top of the photo, and that it's fine if the photo looks sideways to them: what matters is which row is at the top. When they're typing, say neither: nothing looks sideways in their hands.

Steps 5 and 6 are where photos come out turned. A photo often shows a strip of the next side past an edge; if it does, use it to check which way up the photo is, and turn your reading to match.

After each photo, check its center is the one asked for. If it isn't, say which side they sent and ask for the right one, repeating that step's instruction; don't move on. Then give the next step.

These are the standard colors (white opposite yellow, green opposite blue, red opposite orange). If their puzzle differs, start from white up and any center next to white facing them, and name each side by the center it really has.

If they'd rather type the colors, or ask for all the steps at once, give the same steps as one numbered list.

## 3. Reading the colors

Use the letters **W** white, **Y** yellow, **G** green, **B** blue, **R** red, **O** orange, and **?** for a sticker they can't make out. Read each side **row by row from its top-left sticker**, as it looks with the step's center at the top.

The person doesn't know these letters. The first time you show them (an example of how to type a side, or your read-back of one), give the key in one line: W white, Y yellow, G green, B blue, R red, O orange. An example of a side must be one their puzzle could show: its center (the fifth sticker) is that side's color.

- **Typed**: let them give each side any way that's clear ("orange red red / white red blue / …", "ORR WRB GGY", a list of 9 colors) and turn it into 9 letters. Read each side back in one line as you take it, so a typo shows up while that side is still in front of them.
- **Photos**: ask for each side taken straight on, in good light, with the whole side in the frame. Orange and red, and white and yellow, are easy to confuse in photos: use the centers as references for each color. If a photo is unclear, ask for that side again rather than guessing; mark any sticker you can't read as `?`.

The tool names the sides by place, held with white on top and green facing you: `top` is the white side, `front` green, `right` red, `back` blue, `left` orange, `bottom` yellow. Read this way, each side is already in the orientation the tool expects. When the tool names a sticker by place ("top face, row 1, column 3"), tell them by color ("the white side, top row, right-hand sticker, with blue at the top").

Each color appears exactly 9 times in all.

## 4. Confirm before solving

Always show what you read before calling the tool, as six small grids labeled by center color, the white and yellow ones also by the center on top, under the letter key if you haven't given it yet, for example:

```
W white, Y yellow, G green, B blue, R red, O orange

Green    Red      Blue     Orange
G G Y    R R R    B B B    O O O
G G Y    R R R    B B B    O O O
G G Y    R R R    B B B    O O O

White          Yellow
(blue on top)  (green on top)
W W G          Y Y Y
W W G          Y Y Y
W W G          Y Y Y
```

Count the colors: if one isn't on exactly 9 stickers, point that out.

For typed colors given one side at a time, they already checked each side as you read it back, so don't ask them to turn the puzzle through all six again: ask them to look over the grids for a typo, and call `solve_3x3` once they say it's right. If they typed several sides in one message, nothing was read back yet, so the grids are their check: ask them to compare each grid with that side of the puzzle, and call once they say it's right.

From photos, the grids are the person's only chance to catch a sticker you misread, so show them and wait the same way: end the reply by asking them to correct anything that looks wrong, and call `solve_3x3` only once they say it's right. Don't ask whether each side is the right way up: a photo can't tell you that, and asking makes them check every face. A side read the wrong way up almost always makes a state that can't be reached, which the tool rejects; only then ask about orientation, and only for the sides whose stickers it names (see "Invalid or incomplete" below).

Whichever way the colors came, and even if they say up front that they've checked them, never call `solve_3x3` in the reply that first shows the grids.

## 5. Solving

Call `solve_3x3` with the six sides. What comes back:

- **A solution**: give the moves, grouped in fives so they're easy to follow, and remind them to hold the puzzle as they started, white center up and green center facing them, and keep it so throughout. For a beginner, explain the notation once, by side:
  - A letter turns one side a quarter turn, **clockwise as if looking straight at that side**. Since they can't see three of the sides, say each one by what they see from the front (green facing them):
    - `U`, the white layer on top: its front row moves to their **left**.
    - `D`, the yellow layer underneath: its front row moves to their **right**.
    - `R`, the red layer on their right: its front column moves **up**.
    - `L`, the orange layer on their left: its front column moves **down**.
    - `F`, the green side facing them: turns clockwise, as they see it.
    - `B`, the blue layer at the back: its top row moves to their **left**.
  - A prime, `R'`, turns the same layer the other way; a `2`, `R2`, a half turn (either way).

  On a phone that is already a full screen, so keep this reply to the grip reminder, the moves and the notation, then the links, and nothing else. After each group of five they can ask if something looks wrong; if they lost their place, see "If they get lost" below.

  End with both links, one short line each, and say which to start with: Learn if they want to understand the puzzle, Open in 3D if they just want it solved.
  - **Open in 3D** (`solveLink`): opens their exact puzzle in 3D, where Solve works out a solution and steps through it with Next. Its moves can differ from yours, so say to follow one or the other, not to compare them move by move.
  - **Learn to solve it** (`guidedSolveLink`): a beginner's method guided solve of their own scramble, one explained step at a time, so they learn how to solve it rather than only copying moves.
- **Already solved**: tell them; no moves needed.
- **Invalid or incomplete**: say what the tool found (for example a twisted corner or a color on 10 stickers), list the stickers it names, and ask them to recheck just those against the puzzle; from photos, also ask whether those sides' photos had the step's center at the top (which center was at the top of the photo), and rotate your reading to match. Then call again with the corrections. If they can't tell which way up a photo was, don't make them guess: call the tool again with each of those sides turned a quarter, a half and three quarters, one side at a time, and keep the reading it solves; say which side you turned. Show the corrected grids before giving the solution. If photos keep being misread, offer the scanner link (`scanLink`), which opens the app's camera scanner for a 3×3 (they'll be asked to allow the camera).
- **An error about the input** (a face with 8 letters, an unknown letter): fix your own call; ask them only if you can't tell what they meant.

## 6. If they get lost

If a move went wrong or they lost their place, don't try to work out where they are from the moves. Ask for the puzzle's state again, the same way (one side at a time, then confirm), and solve it afresh: the new solution starts from wherever their puzzle is now.

## What is sent

Only the 54 sticker colors go to the cubesolve server, to be checked and solved. No account, nothing stored.
