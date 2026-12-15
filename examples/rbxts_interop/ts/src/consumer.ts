import * as gleam from "./gleam/rbxts_interop";

export type InteropProofResult = {
	readonly banner: string;
	readonly statusSummary: string;
	readonly bonusValue: number;
	readonly validatedName: string;
	readonly scoresSum: number;
	readonly pairScore: number;
	readonly packetId: number;
	readonly packetLevel: number;
	readonly partPosition: Vector3;
	readonly colorHex: string;
	readonly udim2OffsetX: number;
	readonly vec2X: number;
	readonly udimOffset: number;
};

type Vector3Check = {
	readonly actual: Vector3;
	readonly expected: Vector3;
	readonly label: string;
};

function assertNever(value: never): never {
	return error(`Unhandled Gleam variant: ${tostring(value)}`);
}

function readReadyScore(status: gleam.PlayerStatus): number {
	switch (status.gleam_tag) {
		case 0:
			return status[1];
		case 1:
			return error(`Expected Ready status, got Cooldown(${status[1]}, ${status[2]})`);
		case 2:
			return error("Expected Ready status, got Offline");
		default:
			return assertNever(status);
	}
}

function expectSome<T>(option: gleam.GleamOption<T>, label: string): T {
	switch (option.gleam_tag) {
		case 0:
			return option[1];
		case 1:
			return error(`Expected Some for ${label}, got None`);
		default:
			return assertNever(option);
	}
}

function assertNone<T>(option: gleam.GleamOption<T>, label: string): void {
	switch (option.gleam_tag) {
		case 0:
			error(`Expected None for ${label}, got Some`);
			return;
		case 1:
			return;
		default:
			assertNever(option);
	}
}

function expectOk<T, E>(result: gleam.GleamResult<T, E>, label: string): T {
	switch (result.gleam_tag) {
		case 0:
			return result[1];
		case 1:
			return error(`Expected Ok for ${label}, got Error(${tostring(result[1])})`);
		default:
			return assertNever(result);
	}
}

function expectError<T, E>(result: gleam.GleamResult<T, E>, label: string): E {
	switch (result.gleam_tag) {
		case 0:
			return error(`Expected Error for ${label}, got Ok`);
		case 1:
			return result[1];
		default:
			return assertNever(result);
	}
}

function sumGleamList(scores: gleam.GleamList<number>): number {
	let total = 0;
	let node = scores;
	while (node !== undefined) {
		total += node.first;
		node = node.rest;
	}
	return total;
}

function assertVector3Near(check: Vector3Check): void {
	const delta = check.actual.sub(check.expected);
	assert(
		delta.Magnitude < 0.001,
		`${check.label}: expected (${check.expected.X}, ${check.expected.Y}, ${check.expected.Z}), got (${check.actual.X}, ${check.actual.Y}, ${check.actual.Z})`,
	);
}

export function runInteropProof(part: Part): InteropProofResult {
	const banner = gleam.default_banner;
	assert(banner === "Gleam+TS", `expected banner Gleam+TS, got ${banner}`);

	const status = gleam.make_status(42);
	const readyScore = readReadyScore(status);
	assert(readyScore === 42, `expected Ready score 42, got ${readyScore}`);
	const statusSummary = gleam.describe_status(status);
	assert(statusSummary === "ready:42", `expected statusSummary ready:42, got ${statusSummary}`);

	const bonusValue = expectSome(gleam.maybe_bonus(150), "maybe_bonus(150)");
	assert(bonusValue === 300, `expected bonusValue 300, got ${bonusValue}`);
	assertNone(gleam.maybe_bonus(10), "maybe_bonus(10)");

	const validatedName = expectOk(gleam.validate_name("Builder"), "validate_name(Builder)");
	assert(validatedName === "Builder", `expected validatedName Builder, got ${validatedName}`);
	const emptyError = expectError(gleam.validate_name(""), "validate_name(empty)");
	assert(emptyError === "empty", `expected empty error, got ${emptyError}`);

	const scores = gleam.make_scores();
	const walkedSum = sumGleamList(scores);
	const scoresSum = gleam.sum_scores(scores);
	assert(walkedSum === scoresSum, `expected walked sum ${walkedSum} to match gleam sum ${scoresSum}`);
	assert(scoresSum === 60, `expected scoresSum 60, got ${scoresSum}`);

	const [pairName, pairScore] = gleam.stats_pair("Builder", 99);
	assert(pairName === "Builder", `expected pairName Builder, got ${pairName}`);
	assert(pairScore === 99, `expected pairScore 99, got ${pairScore}`);

	const packet = gleam.encode_packet(513, 7);
	assert(packet.bit_size === 24, `expected 24-bit packet, got ${packet.bit_size}`);
	assert(packet.bit_offset === 0, `expected zero bit offset, got ${packet.bit_offset}`);
	const [packetId, packetLevel] = expectOk(gleam.decode_packet(packet), "decode_packet");
	assert(packetId === 513, `expected packetId 513, got ${packetId}`);
	assert(packetLevel === 7, `expected packetLevel 7, got ${packetLevel}`);

	const [scaledVec, negatedVec, dotValue, vec2, udim] = gleam.compute_math_proof(
		new Vector3(1, 2, 3),
		new Vector3(4, 5, 6),
	);
	assertVector3Near({
		actual: scaledVec,
		expected: new Vector3(10, 14, 18),
		label: "scaled Vector3",
	});
	assertVector3Near({
		actual: negatedVec,
		expected: new Vector3(-4, -5, -6),
		label: "negated Vector3",
	});
	assert(dotValue === 32, `expected dot product 32, got ${dotValue}`);
	assert(vec2.X === 2 && vec2.Y === 3, `expected Vector2(2, 3), got (${vec2.X}, ${vec2.Y})`);
	assert(
		math.abs(udim.Scale - 0.75) < 0.001 && udim.Offset === 20,
		`expected UDim(0.75, 20), got (${udim.Scale}, ${udim.Offset})`,
	);

	const [partPosition, tintedColor, colorHex, hudSize] = gleam.move_and_tint_part(
		part,
		new Vector3(10, 5, 0),
		math.pi / 2,
	);
	assertVector3Near({
		actual: partPosition,
		expected: new Vector3(10, 5, 0),
		label: "partPosition",
	});
	assert(colorHex === "649696", `expected colorHex 649696, got ${colorHex}`);
	assert(
		tintedColor.ToHex() === "649696",
		`expected tintedColor hex 649696, got ${tintedColor.ToHex()}`,
	);
	assert(
		hudSize.X.Offset === 144 && hudSize.Y.Offset === 52,
		`expected UDim2 offset (144, 52), got (${hudSize.X.Offset}, ${hudSize.Y.Offset})`,
	);

	return {
		banner,
		statusSummary,
		bonusValue,
		validatedName,
		scoresSum,
		pairScore,
		packetId,
		packetLevel,
		partPosition,
		colorHex,
		udim2OffsetX: hudSize.X.Offset,
		vec2X: vec2.X,
		udimOffset: udim.Offset,
	};
}
