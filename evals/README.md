# Evals

A small regression check for the skill, run with [`claude plugin eval`](https://code.claude.com/docs/en/plugin-evals). Run it from the plugin root after changing the skill:

```sh
evals/run.sh
```

It runs `claude plugin eval . --ablation none --model claude-sonnet-5-5 --threshold 0.8 --scaffold --trust-plugin` from the plugin root, and passes any extra arguments on (`evals/run.sh --case photos --runs 1 --keep-temp`). `--scaffold` lets the `photos` case run `copy-photos.sh`, which copies its photos into the run's working directory; `--trust-plugin` skips the trust prompt, so an agent or CI can run it.

Each case is one message, and `solve_3x3` is mocked (`mocks/cubesolve/solve_3x3.md`), so no request reaches the server. The mock's `expect:` holds the exact colors of one scramble, so a run that sends any other color is aborted with score 0.

| Case | Checks |
| --- | --- |
| `opening` | The first reply explains centers and the grip, and nothing more |
| `confirm-first` | Typed sides are shown back with the letter key, white and yellow labeled by the center on top, no photo wording, and no solve yet |
| `solves-confirmed` | Once the person confirms the grids, it solves once with exactly those colors; moves in fives, notation by color, both links |
| `photos` | Six photos are read with every row right, shown as labeled grids, and not solved until checked (5 runs: photo reading varies) |
| `pyraminx` | Another puzzle is pointed to the app, not solved in chat |

All cases use the same scramble: from solved, white on top and green facing you, `R U2 F' L D2 B R' U F2 D' L2 U' B2 R2 F U`.

## The photos

`photos/photos/` (in the `photos` case) holds one photo per side of a real puzzle in that scramble, taken the way the skill asks: `green.jpg`, `red.jpg`, `blue.jpg`, `orange.jpg` with white at the top of the photo, `white.jpg` with blue at the top and `yellow.jpg` with green at the top. Keep them upright: the mock's `expect:` aborts on the first call with other colors, so a sideways photo can't test the skill's retry with turned sides. Keep them around 1000 px wide (`sips -s format jpeg -Z 1000` converts an iPhone HEIC), and strip their metadata before committing: a phone photo carries its GPS location, and this repo is public. Turn the pixels upright first, as phones store them sideways with a rotation flag that stripping removes.

## If the tool's answer changes

The mock copies the server's answer for this scramble. If `solve_3x3`'s text changes, paste the new answer into the mock's body; the graders in `solves-confirmed` match its moves. `mocks/cubesolve/_tools.json` is the server's own tool description and schema, so the mocked tool reads as the real one; if the tool's description changes, save it again:

```sh
pnpm dlx @modelcontextprotocol/inspector@latest --cli https://www.cubesolve.xyz/mcp --transport http --method tools/list > evals/mocks/cubesolve/_tools.json
```

To read what Claude replied in a run, add `--keep-temp`: each run's `tracePath` in `aggregate-result.json` then stays on disk.
