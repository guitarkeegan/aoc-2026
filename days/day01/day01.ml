let parse input = Aoc.lines input |> List.map int_of_string

let update tbl key ~default f =
  let v = Option.value (Hashtbl.find_opt tbl key) ~default in
  Hashtbl.replace tbl key (f v)

let solve cmp input =
  let lines = parse input in
  let tbl = Hashtbl.create (List.length lines) in
  List.iter (fun n -> update tbl n ~default:0 (fun a -> a + 1)) lines;
  Hashtbl.to_seq tbl |> List.of_seq
  |> List.sort (fun (_, v1) (_, v2) -> cmp v2 v1)
  |> List.filteri (fun i _ -> i < 3)
  |> List.fold_left (fun acc n -> acc * fst n) 1

let part1 = solve (fun a b -> compare b a)
let part2 = solve compare
let () = Aoc.run ~day:1 ~part1 ~part2
