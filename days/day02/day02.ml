(* ai refactored version *)
let parse input = Aoc.lines input |> List.hd |> String.to_seq |> List.of_seq

let make_table waypoints =
  let tbl = Hashtbl.create (List.length waypoints) in
  List.iteri (fun i c -> Hashtbl.add tbl c i) waypoints;
  tbl

let walk_waypoints start tbl prog =
  let rec go current prog acc =
    match prog with
    | [] -> acc
    | c :: rest ->
        let next = Hashtbl.find tbl c in
        let diff =
          if current < next then next - current else next + 6 - current
        in
        go next rest (acc + diff)
  in
  go start prog 0

let tbl = make_table [ 'r'; 'o'; 'y'; 'g'; 'b'; 'v' ]
let longest_tbl = make_table [ 'r'; 'v'; 'b'; 'g'; 'y'; 'o' ]
let part1 input = walk_waypoints 0 tbl (parse input)

let part2 input =
  let sorted =
    parse input
    |> List.sort (fun a b ->
        compare (Hashtbl.find longest_tbl a) (Hashtbl.find longest_tbl b))
  in
  walk_waypoints 0 tbl sorted

let () = Aoc.run ~day:2 ~part1 ~part2
