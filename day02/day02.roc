import "input" as input : Str

part1_example1 = "obbvb"

part1_example2 = "roygbv"

part1_example3 = "vbgyor"

part1_example4 = "vvvvvv"

expect parse_input(part1_example1) |> part1 == 16
expect parse_input(part1_example2) |> part1 == 11
expect parse_input(part1_example3) |> part1 == 30
expect parse_input(part1_example4) |> part1 == 35

part2_example1 = "rybryb"

part2_example2 = "vrvbvg"

part2_example3 = "groovyyoyo"

part2_example4 = "roygbvroygbvroygbv"

expect parse_input(part2_example1) |> part2 == 32
expect parse_input(part2_example2) |> part2 == 33
expect parse_input(part2_example3) |> part2 == 55
expect parse_input(part2_example4) |> part2 == 103

main! = |_| {
	program = parse_input(input)
	echo!("Part1: ${Str.inspect(part1(program))}\n")
	echo!("Part2: ${Str.inspect(part2(program))}\n")
	Ok({})
}

parse_input = |input_str| {
	input_str.trim()
		.replace_each("r", "0,")
		.replace_each("o", "1,")
		.replace_each("y", "2,")
		.replace_each("g", "3,")
		.replace_each("b", "4,")
		.replace_each("v", "5,")
		.split_on(",")
		.keep_oks(I32.from_str)
}

part1 : List(I32) -> I32
part1 = |program| {
	program.fold((0, 0), |(position, distance), waypoint|
		(waypoint, distance + (waypoint - position + 5) % 6 + 1)).1
}

part2 = |program| {
	program.sort_by(|x| (6 - x) % 6) |> part1()
}
