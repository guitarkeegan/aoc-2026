let parse input = Aoc.lines input |> List.hd |> String.to_seq |> List.of_seq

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

let part1 input =
  let program = parse input in
  let wps = [| 'r'; 'o'; 'y'; 'g'; 'b'; 'v' |] in
  let tbl = Hashtbl.create 6 in
  List.iteri
    (fun i c -> Hashtbl.add tbl wps.(i) i)
    (Array.to_seq wps |> List.of_seq);
  walk_waypoints (Hashtbl.find tbl 'r') tbl program

let part2 input =
  let lines = parse input in
  let wps = [| 'r'; 'o'; 'y'; 'g'; 'b'; 'v' |] in
  let longest_ordering = [| 'r'; 'v'; 'b'; 'g'; 'y'; 'o' |] in
  let tbl = Hashtbl.create 6 in
  let longest_tbl = Hashtbl.create 6 in
  List.iteri
    (fun i c -> Hashtbl.add tbl wps.(i) i)
    (Array.to_seq wps |> List.of_seq);
  List.iteri
    (fun i c -> Hashtbl.add longest_tbl longest_ordering.(i) i)
    (Array.to_seq longest_ordering |> List.of_seq);
  let sorted =
    List.sort
      (fun a b ->
        compare (Hashtbl.find longest_tbl a) (Hashtbl.find longest_tbl b))
      lines
  in
  List.iter (fun c -> Printf.printf "%c" c) sorted;
  walk_waypoints (Hashtbl.find tbl 'r') tbl sorted

let () = Aoc.run ~day:2 ~part1 ~part2
