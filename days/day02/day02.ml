let parse input = Aoc.lines input |> List.hd |> String.to_seq |> List.of_seq

let walk_waypoints start tbl prog =
  let rec go current prog acc =
    match prog with
    | [] -> acc
    | c :: rest ->
        let next = Hashtbl.find tbl c in
        let diff =
          if current < next then next - current
          else (* huh *)
            next + 6 - current
        in
        go next rest (acc + diff)
  in
  go start prog 0

let part1 input =
  let program = parse input in
  let wps = [| 'r'; 'o'; 'y'; 'g'; 'b'; 'v' |] in
  let tbl = Hashtbl.create 6 in
  List.iteri
    (fun i c -> Hashtbl.add tbl wps.(i) i)
    (Array.to_seq wps |> List.of_seq);
  walk_waypoints (Hashtbl.find tbl 'r') tbl program

let part2 input =
  let _lines = parse input in
  0

let () = Aoc.run ~day:2 ~part1 ~part2
