import { journeyReleaseSummary } from "./journey-cli";
import { prepareJourneyRelease } from "./promote-journey";
import { flagValues } from "./cli-args";
import { errorText } from "./cli-error";

try {
  const args = process.argv.slice(2);
  const usage = "使い方: npm run journey:release -- --check|--apply --journey 旅行編ID [--through 都市ID] [--narrative 脚本の情報.json]";
  // The mode may follow other options (e.g. `npm run india:release -- --check`).
  const modeIndex = args.findIndex((arg) => arg === "--check" || arg === "--apply");
  if (modeIndex < 0) throw new Error(usage);
  const [mode] = args.splice(modeIndex, 1);
  const { "--journey": journeyId, "--through": through, "--narrative": narrative } = flagValues(args, ["--journey", "--through", "--narrative"], usage);
  if (!journeyId) throw new Error(usage);
  const apply = mode === "--apply";
  const result = await prepareJourneyRelease(process.cwd(), journeyId, apply, through, narrative);
  for (const line of journeyReleaseSummary(result, apply)) console.log(line);
} catch (error) {
  // The message and what caused it, without a stack trace that would bury them.
  console.error(errorText(error));
  process.exitCode = 1;
}
