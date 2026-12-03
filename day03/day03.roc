import "input" as input : Str

part1_example1 =
	\\#...#
	\\.....
	\\.....
	\\.....
	\\#...#

part1_example2 =
	\\#...#..
	\\.......
	\\..#...#
	\\.......
	\\#...#..
	\\.......
	\\..#...#

part1_example3 =
	\\#.#.#
	\\.....
	\\#.#.#
	\\.....
	\\#.#.#

part1_example4 =
	\\#####
	\\#####
	\\#####
	\\#####
	\\#####

expect parse_input(part1_example1) |> part1 == 1
expect parse_input(part1_example2) |> part1 == 2
expect parse_input(part1_example3) |> part1 == 5
expect parse_input(part1_example4) |> part1 == 30

part2_example1 =
	\\..#..
	\\.....
	\\#...#
	\\.....
	\\..#..

part2_example2 =
	\\..#....
	\\....#..
	\\.#....#
	\\...#...
	\\#....#.
	\\..#....
	\\....#..

part2_example3 =
	\\#.###
	\\.##.#
	\\##.##
	\\.#.#.
	\\.##.#

part2_example4 =
	\\#######
	\\#######
	\\#######
	\\#######
	\\#######
	\\#######
	\\#######

expect parse_input(part2_example1) |> part2 == 1
expect parse_input(part2_example2) |> part2 == 6
expect parse_input(part2_example3) |> part2 == 5
expect parse_input(part2_example4) |> part2 == 196

Tree : { row : I32, col : I32 }

Map : Set(Tree)

main! = |_| {
	map = parse_input(input)
	echo!("Part1: ${Str.inspect(part1(map))}\n")
	echo!("Part2: ${Str.inspect(part2(map))}\n")
	Ok({})
}

parse_input = |input_str| {
	parse_position = |row| |map, (col, position)| match position {
		'#' => map.insert({ row: row.to_i32_wrap(), col: col.to_i32_wrap() })
		_ => map
	}

	parse_row = |map, row_str, row| {
		row_str
			.iter_utf8()
			.with_index()
			.fold(map, parse_position(row))
	}

	input_str
		.trim()
		.split_on("\n")
		.fold_with_index(Map.empty(), parse_row)
}

part1 : Map -> I32
part1 = |map| {
	var $squares = 0

	for tree in map {
		for top_right_corner in map.keep_if(|{ row, col }| row == tree.row and col > tree.col) {
			distance = top_right_corner.col - tree.col
			bottom_right_corner = { row: tree.row + distance, col: tree.col + distance }
			bottom_left_corner = { row: tree.row + distance, col: tree.col }
			if map.contains(bottom_right_corner) and map.contains(bottom_left_corner) {
				$squares = $squares + 1
			}
		}
	}
	$squares
}

part2 : Map -> I32
part2 = |map| {
	var $squares = 0

	for tree in map {
		for top_right_corner in map.keep_if(|{ row, col }| row >= tree.row and col > tree.col) {
			x = top_right_corner.col - tree.col
			y = top_right_corner.row - tree.row
			bottom_right_corner = { row: tree.row + x + y, col: tree.col + x - y }
			bottom_left_corner = { row: tree.row + x, col: tree.col - y }
			if map.contains(bottom_right_corner) and map.contains(bottom_left_corner) {
				$squares = $squares + 1
			}
		}
	}
	$squares
}
