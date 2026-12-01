
import "input" as input : Str

main! = |_| {
	ids = parse_input(input)
	echo!("Part1: ${Str.inspect(part1(ids))}\n")
	echo!("Part2: ${Str.inspect(part2(ids))}\n")
	Ok({})
}

parse_input = |input_str| {
	input_str.trim().split_on("\n").map(
		|str| match U64.from_str(str) {
			Ok(int) => int
			Err(BadNumStr) => 0
		},
	)
}

count_ids = |ids| {
	var $counts = Dict.empty()

	for id in ids {
		$counts = $counts.update(
			id,
			|existing| match existing {
				Ok(count) => Ok(count + 1)
				Err(Missing) => Ok(1)
			},
		)
	}

	$counts
}

part1 = |ids| {
	count_ids(ids)
		.to_list()
		.sort_by_reversed(|(_, v)| v)
		.sublist({ len: 3, start: 0 })
		.fold(1, |product, (id, _)| product * id)
}

part2 = |ids| {
	count_ids(ids)
		.to_list()
		.sort_by(|(_, v)| v)
		.sublist({ len: 3, start: 0 })
		.fold(1, |product, (id, _)| product * id)
}
