let parse input = Aoc.grid input

let check_squares row grid =
  let count = ref 0 in
  let rows_len = Array.length grid in

  let rec go left_pointer =
    if left_pointer >= Dynarray.length row - 1 then !count
    else
      let upper_right = Dynarray.get_last row in
      let upper_left = Dynarray.get row left_pointer in
      let side_len = snd upper_right - snd upper_left in
      let lower_left, lower_right =
        ( (fst upper_left + side_len, snd upper_left),
          (fst upper_right + side_len, snd upper_right) )
      in
      if
        fst lower_left < rows_len
        && grid.(fst lower_left).(snd lower_left) = '#'
        && fst lower_right < rows_len
        && grid.(fst lower_right).(snd lower_right) = '#'
      then incr count;
      go (left_pointer + 1)
  in
  go 0

let part1 input =
  let grid = parse input in
  let count = ref 0 in
  let row = Dynarray.create () in
  Dynarray.ensure_capacity row (Array.length grid.(0));
  for r = 0 to Array.length grid - 1 do
    for c = 0 to Array.length grid.(r) - 1 do
      if grid.(r).(c) = '#' then (
        Dynarray.add_last row (r, c);
        count := !count + check_squares row grid)
    done;
    Dynarray.clear row
  done;
  !count

let part2 input =
  let _lines = parse input in
  0

let () = Aoc.run ~day:3 ~part1 ~part2
