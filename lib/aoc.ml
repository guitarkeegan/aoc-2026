(* Shared helpers for every day. *)

let read_file path = In_channel.with_open_text path In_channel.input_all

(* Lines of the input, without the trailing empty line. *)
let lines s =
  match List.rev (String.split_on_char '\n' s) with
  | "" :: rest -> List.rev rest
  | l -> List.rev l

(* Blank-line separated blocks, each split into lines. *)
let blocks s =
  let rec go acc cur = function
    | [] -> List.rev (if cur = [] then acc else List.rev cur :: acc)
    | "" :: rest -> go (if cur = [] then acc else List.rev cur :: acc) [] rest
    | l :: rest -> go acc (l :: cur) rest
  in
  go [] [] (lines s)

(* All integers (including negatives) appearing anywhere in a string. *)
let ints s =
  let n = String.length s in
  let rec go i acc =
    if i >= n then List.rev acc
    else
      let neg = s.[i] = '-' && i + 1 < n && s.[i + 1] >= '0' && s.[i + 1] <= '9' in
      let start = if neg then i + 1 else i in
      if start < n && s.[start] >= '0' && s.[start] <= '9' then begin
        let j = ref start in
        while !j < n && s.[!j] >= '0' && s.[!j] <= '9' do incr j done;
        let v = int_of_string (String.sub s start (!j - start)) in
        go !j ((if neg then -v else v) :: acc)
      end
      else go (i + 1) acc
  in
  go 0 []

(* A rectangular grid of chars, indexed grid.(row).(col). *)
let grid s = lines s |> List.map (fun l -> String.to_seq l |> Array.of_seq) |> Array.of_list

let time f x =
  let t0 = Unix.gettimeofday () in
  let r = f x in
  (r, Unix.gettimeofday () -. t0)

(* Resolve the CLI argument to a file:
   - an existing path is used as-is
   - otherwise "test" / "input" / "test2" ... is looked up in data/dayNN/ *)
let resolve ~day arg =
  if Sys.file_exists arg then arg else Printf.sprintf "data/day%02d/%s" day arg

let run_with ~show ~day ~part1 ~part2 =
  let files =
    match Array.to_list Sys.argv |> List.tl with
    | [] ->
        (* No args: run every data file that exists for this day. *)
        let dir = Printf.sprintf "data/day%02d" day in
        if Sys.file_exists dir then
          Sys.readdir dir |> Array.to_list |> List.sort compare
          |> List.filter (fun f -> f.[0] <> '.')
          |> List.map (Filename.concat dir)
        else []
    | args -> List.map (resolve ~day) args
  in
  if files = [] then prerr_endline "no input files found";
  List.iter
    (fun path ->
      Printf.printf "== %s ==\n%!" path;
      match read_file path with
      | exception Sys_error e -> Printf.printf "  %s\n%!" e
      | input ->
          [ ("part 1", part1); ("part 2", part2) ]
          |> List.iter (fun (name, f) ->
                 match time f input with
                 | ans, dt -> Printf.printf "  %s: %-20s (%.1fms)\n%!" name (show ans) (dt *. 1000.)
                 | exception e -> Printf.printf "  %s: ERROR %s\n%!" name (Printexc.to_string e)))
    files

let run ~day ~part1 ~part2 = run_with ~show:string_of_int ~day ~part1 ~part2
let run_str ~day ~part1 ~part2 = run_with ~show:Fun.id ~day ~part1 ~part2
