// A scene's quiz written where it is asked (docs/16 stage 4b-2, docs/17 stage 2): each question is a `::: quiz <questionId>`
// block in the scene's knot, in the order the game asks them. The build reads the blocks out of the Ink, puts `-> quiz(n) ->`
// (the n-th block of the knot) where each one stood and blank lines for its other lines (so Ink's line numbers stay the
// file's), and makes the scene's questions from them; the sources of each question are in a data file's `sources`, under
// the question's ID.
//
//   ::: quiz eg_cairo_citadel_clock_exchange
//   difficulty: easy
//   question: 時計はフランス王からの贈り物だった。お返しにエジプトが渡した物は？
//   answer: フランス軍のためのアラブ馬200頭
//   answer: シタデルの金の玉座
//   answer: ルクソール神殿のオベリスク
//   correct: 3
//   hint: エジプトは、時計よりずっと古い時代の物を差し出した。
//   right: 時計は1846年ごろ、…
//   wrong: エジプトが渡したのは…
//   :::

import { goneBlockKind, REGISTRATION_KINDS, registrationKind, type RegistrationBlock } from "./registration-blocks";

/** A question's fields, in the order a block is written (`answer` three times, the options A, B and C). */
export const QUIZ_BLOCK_FIELDS = [
  { key: "difficulty", required: true },
  { key: "question", required: true },
  { key: "answer", required: true },
  { key: "correct", required: true },
  { key: "hint", required: true },
  { key: "heroine_hint", required: false },
  { key: "right", required: true },
  { key: "heroine_right", required: false },
  { key: "wrong", required: true },
  { key: "reveal", required: false },
  { key: "reveal_photo", required: false },
  { key: "reveal_caption", required: false },
] as const;

const OPTION_IDS = ["A", "B", "C"] as const;
const DIFFICULTIES = ["easy", "medium", "hard"] as const;

/** A question as a block gives it (the quiz schema's question without its sources). */
export type BlockQuestion = {
  id: string;
  questionJa: string;
  options: { id: (typeof OPTION_IDS)[number]; textJa: string }[];
  correctOptionId: (typeof OPTION_IDS)[number];
  hintJa: string;
  correctExplanationJa: string;
  incorrectExplanationJa: string;
  difficulty: (typeof DIFFICULTIES)[number];
  hintHeroineJa?: string;
  heroineCorrectJa?: string;
  revealRegion?: { x: number; y: number; width: number; height: number };
  revealImageAssetId?: string;
  revealCaptionJa?: string;
};

export type QuizBlock = { knot: string | undefined; line: number; question: BlockQuestion };

const OPEN = /^(\s*):::\s*quiz(?:\s+(\S+))?\s*$/u;
/** Any other block: a registration (`::: <kind> <id>`, scripts/registration-blocks.ts). */
const OTHER_OPEN = /^\s*:::\s*([a-z_]+)(?:\s+(\S+))?\s*$/u;
const SCENE_TAG = /#\s*scene:\s*([a-z_]+)/u;
const CLOSE = /^\s*:::\s*$/u;
const KNOT = /^\s*={2,}\s*(?:function\s+)?([A-Za-z_][\w]*)/u;
/** A call of the game's quiz written by hand: the blocks are its only form (docs/16 stage 4b-2). */
const QUIZ_CALL = /->\s*quiz\s*\(/u;

/**
 * Read a story's blocks: the source with `-> quiz(n) ->` in place of each quiz block (n counts the blocks of its knot)
 * and blank lines for each registration block, the questions, in order, and the registrations (read into entries by
 * scripts/registration-blocks.ts). Stops at a block it cannot read, and at a hand-written `-> quiz(n) ->`.
 */
export function readScenarioBlocks(text: string, file: string): { source: string; blocks: QuizBlock[]; registrations: RegistrationBlock[] } {
  const lines = text.split("\n");
  const out: string[] = [];
  const blocks: QuizBlock[] = [];
  const registrations: { block: RegistrationBlock; end: number }[] = [];
  const counts = new Map<string, number>();
  let knot: string | undefined;
  let inComment = false;
  for (let index = 0; index < lines.length; index += 1) {
    const raw = lines[index];
    const where = `${file}:${index + 1}`;
    if (inComment) {
      if (raw.includes("*/")) inComment = false;
      out.push(raw);
      continue;
    }
    const code = raw.split("//")[0];
    if (code.includes("/*") && !code.slice(code.indexOf("/*")).includes("*/")) inComment = true;
    const knotMatch = KNOT.exec(raw);
    if (knotMatch) knot = knotMatch[1];
    const open = OPEN.exec(raw);
    if (!open) {
      if (QUIZ_CALL.test(code))
        throw new Error(`クイズは台本の「::: quiz <問題ID>」の欄で書きます。\`-> quiz(n) ->\` は書けません（ビルドが欄から作ります）: ${where}`);
      const other = OTHER_OPEN.exec(raw);
      const gone = other ? goneBlockKind(other[1]) : undefined;
      if (gone) throw new Error(`${gone}: ${where}`);
      if (/^\s*:::/u.test(raw) && !(other && registrationKind(other[1])))
        throw new Error(`知らない欄です（書ける欄：${["quiz", ...REGISTRATION_KINDS.map((kind) => kind.name)].join("・")}）: ${where}`);
      if (!other) {
        out.push(raw);
        continue;
      }
      if (!other[2]) throw new Error(`欄にIDがありません（::: ${other[1]} <ID>）: ${where}`);
      const { fields, end } = blockFields(lines, index, file, `${other[1]} ${other[2]}`);
      registrations.push({ block: { kind: other[1], id: other[2], line: index + 1, fields }, end });
      for (let blank = index; blank <= end; blank += 1) out.push("");
      index = end;
      continue;
    }
    const id = open[2];
    if (!id) throw new Error(`クイズの欄に問題IDがありません（::: quiz <問題ID>）: ${where}`);
    const { fields, end } = blockFields(lines, index, file, `問題 ${id}`);
    const count = (counts.get(knot ?? "") ?? 0) + 1;
    counts.set(knot ?? "", count);
    blocks.push({ knot, line: index + 1, question: blockQuestion(id, fields, file) });
    out.push(`${open[1]}-> quiz(${count}) ->`);
    for (let blank = index + 1; blank <= end; blank += 1) out.push("");
    index = end;
  }
  // The knot right below a registration block: only blank lines, comments and other blocks (blank in `out`) between.
  for (const { block, end } of registrations) {
    let next = end + 1;
    while (next < out.length && (!out[next].trim() || out[next].trim().startsWith("//"))) next += 1;
    const knot = next < out.length ? KNOT.exec(out[next])?.[1] : undefined;
    if (!knot) continue;
    let scene: string | undefined;
    for (let tag = next + 1; tag < out.length && out[tag].trim().startsWith("#") && !scene; tag += 1) scene = SCENE_TAG.exec(out[tag])?.[1];
    block.below = { knot, ...(scene ? { scene } : {}) };
  }
  return { source: out.join("\n"), blocks, registrations: registrations.map((item) => item.block) };
}

/** A block's `name: value` lines, from the line after its opening line (`start`) to its closing `:::` (`end`). */
function blockFields(lines: readonly string[], start: number, file: string, label: string): { fields: RegistrationBlock["fields"]; end: number } {
  const fields: RegistrationBlock["fields"] = [];
  let end = start + 1;
  for (; end < lines.length && !CLOSE.test(lines[end]); end += 1) {
    const body = lines[end];
    if (!body.trim()) continue;
    if (OTHER_OPEN.test(body)) break;
    const match = /^\s*([a-z_]+)\s*:\s?(.*)$/u.exec(body);
    if (!match) throw new Error(`欄の行は「名前: 中身」で書きます（${label}）: ${file}:${end + 1}`);
    fields.push({ key: match[1], value: match[2].trim(), line: end + 1 });
  }
  if (end >= lines.length || !CLOSE.test(lines[end])) throw new Error(`欄が「:::」で閉じていません（${label}）: ${file}:${start + 1}`);
  return { fields, end };
}

function blockQuestion(id: string, fields: { key: string; value: string; line: number }[], file: string): BlockQuestion {
  const known = new Set<string>(QUIZ_BLOCK_FIELDS.map((field) => field.key));
  const values = new Map<string, { value: string; line: number }[]>();
  for (const field of fields) {
    if (!known.has(field.key))
      throw new Error(`クイズの欄に知らない名前「${field.key}」があります（書ける名前：${[...known].join("・")}。問題 ${id}）: ${file}:${field.line}`);
    if (!field.value) throw new Error(`クイズの欄の「${field.key}」が空です（問題 ${id}）: ${file}:${field.line}`);
    values.set(field.key, [...(values.get(field.key) ?? []), field]);
  }
  for (const field of QUIZ_BLOCK_FIELDS) {
    const found = values.get(field.key) ?? [];
    if (field.required && !found.length) throw new Error(`クイズの欄に「${field.key}:」がありません（問題 ${id}）: ${file}`);
    const many = field.key === "answer" ? OPTION_IDS.length : 1;
    if (field.key === "answer" && found.length !== many)
      throw new Error(`クイズの欄の「answer:」は、出す順に${many}つ書きます（${found.length}つあります。問題 ${id}）: ${file}:${found[0]?.line ?? ""}`);
    if (field.key !== "answer" && found.length > 1) throw new Error(`クイズの欄の「${field.key}:」が2つあります（問題 ${id}）: ${file}:${found[1].line}`);
  }
  const one = (key: string) => values.get(key)?.[0];
  const difficulty = one("difficulty")!;
  if (!(DIFFICULTIES as readonly string[]).includes(difficulty.value))
    throw new Error(`「difficulty:」は ${DIFFICULTIES.join("・")} のどれかです（問題 ${id}）: ${file}:${difficulty.line}`);
  const correct = one("correct")!;
  const correctIndex = Number(correct.value) - 1;
  if (!/^[1-3]$/u.test(correct.value))
    throw new Error(`「correct:」は正しい答えの番号（1・2・3。answer: を書いた順）です（問題 ${id}）: ${file}:${correct.line}`);
  const reveal = one("reveal");
  let revealRegion: BlockQuestion["revealRegion"];
  if (reveal) {
    const numbers = reveal.value.split(/\s+/u).map(Number);
    if (numbers.length !== 4 || numbers.some((number) => !Number.isFinite(number)))
      throw new Error(`「reveal:」は写真の範囲を「x y 幅 高さ」（0〜1の数4つ）で書きます（問題 ${id}）: ${file}:${reveal.line}`);
    revealRegion = { x: numbers[0], y: numbers[1], width: numbers[2], height: numbers[3] };
  }
  const optional = (key: string) => one(key)?.value;
  return {
    id,
    questionJa: one("question")!.value,
    options: values.get("answer")!.map((answer, index) => ({ id: OPTION_IDS[index], textJa: answer.value })),
    correctOptionId: OPTION_IDS[correctIndex],
    hintJa: one("hint")!.value,
    correctExplanationJa: one("right")!.value,
    incorrectExplanationJa: one("wrong")!.value,
    difficulty: difficulty.value as BlockQuestion["difficulty"],
    ...(optional("heroine_hint") !== undefined ? { hintHeroineJa: optional("heroine_hint") } : {}),
    ...(optional("heroine_right") !== undefined ? { heroineCorrectJa: optional("heroine_right") } : {}),
    ...(revealRegion ? { revealRegion } : {}),
    ...(optional("reveal_photo") !== undefined ? { revealImageAssetId: optional("reveal_photo") } : {}),
    ...(optional("reveal_caption") !== undefined ? { revealCaptionJa: optional("reveal_caption") } : {}),
  };
}

/** The Japanese a block shows (for the English version's table: its English is in the story's English file). */
export function quizBlockTexts(question: BlockQuestion): string[] {
  return [question.questionJa, ...question.options.map((option) => option.textJa), question.hintJa, question.hintHeroineJa,
    question.correctExplanationJa, question.heroineCorrectJa, question.incorrectExplanationJa, question.revealCaptionJa]
    .filter((text): text is string => text !== undefined);
}

/** A question written as its block (the form readScenarioBlocks reads), each line with `indent` before it. */
export function quizBlockLines(question: BlockQuestion, indent = ""): string[] {
  const region = question.revealRegion;
  const rows: [string, string | undefined][] = [
    ["difficulty", question.difficulty],
    ["question", question.questionJa],
    ...question.options.map((option): [string, string] => ["answer", option.textJa]),
    ["correct", String(OPTION_IDS.indexOf(question.correctOptionId) + 1)],
    ["hint", question.hintJa],
    ["heroine_hint", question.hintHeroineJa],
    ["right", question.correctExplanationJa],
    ["heroine_right", question.heroineCorrectJa],
    ["wrong", question.incorrectExplanationJa],
    ["reveal", region && `${region.x} ${region.y} ${region.width} ${region.height}`],
    ["reveal_photo", question.revealImageAssetId],
    ["reveal_caption", question.revealCaptionJa],
  ];
  return [`${indent}::: quiz ${question.id}`, ...rows.flatMap(([key, value]) => value === undefined ? [] : [`${indent}${key}: ${value}`]), `${indent}:::`];
}
