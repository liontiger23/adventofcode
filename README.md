# Advent of Code (multi-year)

One repository, one self-contained Stack package per year. Each year owns its
own `Util.hs` and other shared helpers (copies are fine — no cross-year
coupling on purpose).

## Building

Always build a specific year so other years are never recompiled:

```sh
stack build aoc2025     # or aoc2024, etc.
```

## Running

Each year has an executable named `aocYYYY-exe` taking `<day> <part>` and the
puzzle input on stdin:

```sh
stack exec aoc2025-exe -- 12 1 < 2025/input.txt
```

## Adding a new year (e.g. 2026)

1. Copy a previous year's skeleton:

   ```sh
   cp -r 2025 2026
   ```

2. In `2026/`:
   - rename the package to `aoc2026` in `package.yaml` (exe/test names too),
   - clear out `src/Puzzle*.hs` and the dispatcher in `src/Lib.hs`,
   - keep `src/Util.hs` and other helpers (it's fine that they're copies).

3. Add `- 2026` to `packages:` in the root `stack.yaml`.

4. Build: `stack build aoc2026`.

Old years are never rebuilt — they're separate packages and their code is
untouched.
