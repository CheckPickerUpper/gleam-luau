import * as gleam from "./gleam/rbxts_interop";
import {
	gleam_empty_list,
	gleam_error,
	gleam_none,
	gleam_ok,
	gleam_some,
} from "./gleam/gleam_runtime";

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
	switch (status.Variant) {
		case "Ready":
			return status.score;
		case "Cooldown":
			return error(`Expected Ready status, got Cooldown(${status.seconds}, ${status.label})`);
		case "Offline":
			return error("Expected Ready status, got Offline");
		default:
			return assertNever(status);
	}
}

function expectSome<T>(option: gleam.GleamOption<T>, label: string): T {
	switch (option.Variant) {
		case "Some":
			return option[1];
		case "None":
			return error(`Expected Some for ${label}, got None`);
		default:
			return assertNever(option);
	}
}

function assertNone<T>(option: gleam.GleamOption<T>, label: string): void {
	switch (option.Variant) {
		case "Some":
			error(`Expected None for ${label}, got Some`);
			return;
		case "None":
			return;
		default:
			assertNever(option);
	}
}

function expectOk<T, E>(result: gleam.GleamResult<T, E>, label: string): T {
	switch (result.Variant) {
		case "Ok":
			return result[1];
		case "Error":
			return error(`Expected Ok for ${label}, got Error(${tostring(result[1])})`);
		default:
			return assertNever(result);
	}
}

function expectError<T, E>(result: gleam.GleamResult<T, E>, label: string): E {
	switch (result.Variant) {
		case "Ok":
			return error(`Expected Error for ${label}, got Ok`);
		case "Error":
			return result[1];
		default:
			return assertNever(result);
	}
}

function sumGleamList(scores: gleam.GleamList<number>): number {
	let total = 0;
	let node = scores;
	while (node.rest !== undefined) {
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

	const gleamCooldown = gleam.make_status(0);
	const gleamOffline = gleam.make_status(-1);
	const constructedReady = gleam.Ready(42);
	const constructedCooldown = gleam.Cooldown(2.5, "recovering");
	const constructedOffline = gleam.Offline;
	assert(
		gleam.describe_status(constructedReady) === "ready:42",
		"TS Ready(42) matches Gleam case",
	);
	assert(
		gleam.describe_status(constructedCooldown) === "cooldown:recovering:2.5",
		"TS Cooldown(2.5, recovering) matches Gleam case",
	);
	assert(
		gleam.describe_status(constructedOffline) === "offline",
		"TS Offline matches Gleam case",
	);
	assert(
		gleam.status_equals(constructedReady, status),
		"TS Ready(42) equals Gleam Ready(42)",
	);
	assert(
		gleam.status_equals(constructedCooldown, gleamCooldown),
		"TS Cooldown equals Gleam Cooldown",
	);
	assert(
		gleam.status_equals(constructedOffline, gleamOffline),
		"TS Offline equals Gleam Offline",
	);
	assert(
		!gleam.status_equals(constructedReady, gleamOffline),
		"TS Ready(42) differs from Gleam Offline",
	);
	assert(
		expectOk(gleam.lookup_status_rank(constructedReady), "lookup_status_rank(Ready)") === 1,
		"TS Ready(42) hits Gleam Dict key",
	);
	assert(
		expectOk(gleam.lookup_status_rank(constructedCooldown), "lookup_status_rank(Cooldown)") ===
			2,
		"TS Cooldown hits Gleam Dict key",
	);
	assert(
		expectOk(gleam.lookup_status_rank(constructedOffline), "lookup_status_rank(Offline)") === 3,
		"TS Offline hits Gleam Dict key",
	);

	const gleamBonus = gleam.maybe_bonus(150);
	const gleamNoBonus = gleam.maybe_bonus(10);
	const bonusValue = expectSome(gleamBonus, "maybe_bonus(150)");
	assert(bonusValue === 300, `expected bonusValue 300, got ${bonusValue}`);
	assertNone(gleamNoBonus, "maybe_bonus(10)");

	const constructedSome = gleam_some(300);
	const constructedNone = gleam_none;
	assert(
		gleam.describe_option(constructedSome) === "some:300",
		"TS gleam_some(300) matches Gleam case",
	);
	assert(
		gleam.describe_option(constructedNone) === "none",
		"TS gleam_none matches Gleam case",
	);
	assert(
		gleam.option_equals(constructedSome, gleamBonus),
		"TS gleam_some(300) equals Gleam Some(300)",
	);
	assert(
		gleam.option_equals(constructedNone, gleamNoBonus),
		"TS gleam_none equals Gleam None",
	);
	assert(
		!gleam.option_equals(constructedSome, gleamNoBonus),
		"TS gleam_some(300) differs from Gleam None",
	);
	assert(
		expectOk(gleam.lookup_option_label(constructedSome), "lookup_option_label(Some)") ===
			"bonus",
		"TS gleam_some(300) hits Gleam Dict key",
	);
	assert(
		expectOk(gleam.lookup_option_label(constructedNone), "lookup_option_label(None)") ===
			"empty",
		"TS gleam_none hits Gleam Dict key",
	);

	const gleamValidName = gleam.validate_name("Builder");
	const gleamEmptyName = gleam.validate_name("");
	const validatedName = expectOk(gleamValidName, "validate_name(Builder)");
	assert(validatedName === "Builder", `expected validatedName Builder, got ${validatedName}`);
	const emptyError = expectError(gleamEmptyName, "validate_name(empty)");
	assert(emptyError === "empty", `expected empty error, got ${emptyError}`);

	const constructedOk = gleam_ok("Builder");
	const constructedError = gleam_error("empty");
	assert(
		gleam.describe_result(constructedOk) === "ok:Builder",
		"TS gleam_ok(Builder) matches Gleam case",
	);
	assert(
		gleam.describe_result(constructedError) === "error:empty",
		"TS gleam_error(empty) matches Gleam case",
	);
	assert(
		gleam.result_equals(constructedOk, gleamValidName),
		"TS gleam_ok(Builder) equals Gleam Ok(Builder)",
	);
	assert(
		gleam.result_equals(constructedError, gleamEmptyName),
		"TS gleam_error(empty) equals Gleam Error(empty)",
	);
	assert(
		!gleam.result_equals(constructedOk, gleamEmptyName),
		"TS gleam_ok(Builder) differs from Gleam Error(empty)",
	);
	assert(
		expectOk(gleam.lookup_result_code(constructedOk), "lookup_result_code(Ok)") === 200,
		"TS gleam_ok(Builder) hits Gleam Dict key",
	);
	assert(
		expectOk(gleam.lookup_result_code(constructedError), "lookup_result_code(Error)") === 400,
		"TS gleam_error(empty) hits Gleam Dict key",
	);

	const scores = gleam.make_scores();
	const walkedSum = sumGleamList(scores);
	const scoresSum = gleam.sum_scores(scores);
	assert(walkedSum === scoresSum, `expected walked sum ${walkedSum} to match gleam sum ${scoresSum}`);
	assert(scoresSum === 60, `expected scoresSum 60, got ${scoresSum}`);

	const emptyScoresSum = gleam.sum_scores(gleam_empty_list);
	assert(emptyScoresSum === 0, `expected emptyScoresSum 0, got ${emptyScoresSum}`);
	const constructedScoresSum = gleam.sum_scores({
		first: 15,
		rest: { first: 25, rest: gleam_empty_list },
	});
	assert(
		constructedScoresSum === 40,
		`expected constructedScoresSum 40, got ${constructedScoresSum}`,
	);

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
