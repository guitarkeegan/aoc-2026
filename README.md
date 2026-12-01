# Advent of Code 2026 (OCaml)

## Layout

```
lib/aoc.ml            shared helpers + runner
days/dayNN/dayNN.ml   solution for each day
data/dayNN/test       sample input from the puzzle text
data/dayNN/input      real puzzle input (git-ignored)
new-day               creates a new day's folders and files
```

## Starting a day

```sh
./new-day 3
```

This creates `days/day03/` from the template and an empty `data/day03/test`.
If `AOC_SESSION` is set, it also downloads your real input to `data/day03/input`
(once; it won't download again if the file is already there).

Paste the puzzle's example into `data/day03/test`.

## Running

```sh
dune exec day03               # run every file in data/day03/ (test, input, ...)
dune exec day03 test          # data/day03/test
dune exec day03 input         # data/day03/input
dune exec day03 test2         # any other file you add to data/day03/
dune exec day03 path/to/file  # a real path also works
dune exec -w day03 test       # rebuild and rerun each time you save
```

Each part prints its answer and how long it took. If one part throws, the
other part still prints.

## Writing a solution

```ocaml
let parse input = Aoc.lines input

let part1 input = ...   (* string -> int *)
let part2 input = ...

let () = Aoc.run ~day:3 ~part1 ~part2       (* use Aoc.run_str for string answers *)
```

Helpers in `Aoc`:

| function | what it does |
| --- | --- |
| `lines s` | split into lines, dropping the trailing empty one |
| `blocks s` | groups of lines separated by blank lines |
| `ints s` | every integer in the string, including negatives |
| `grid s` | `char array array`, indexed `g.(row).(col)` |
| `read_file path` | whole file as a string |

## Downloading inputs automatically

1. Log in at https://adventofcode.com.
2. Open DevTools → **Application** (Firefox: **Storage**) → **Cookies** →
   `https://adventofcode.com`, and copy the value of the `session` cookie.
3. `cp .envrc.example .envrc`, paste the value into `AOC_SESSION`, and set
   `AOC_USER_AGENT` to something with your contact info.
4. `direnv allow`

direnv loads these variables whenever you `cd` into this folder. `.envrc` is
git-ignored, so the cookie won't be committed.

The cookie gives access to your account, so keep it private. It eventually
expires; if downloads start failing, log in again and copy a new one.

## Formatting

```sh
dune fmt
```
