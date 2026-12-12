// Reading an authoring command's options: `--flag value` pairs, each one of the command's flags, at most once, with a
// value that is not another option. Anything else stops the command with its usage.

/** The `--flag value` options of `args`; throws `usage` for an unknown, repeated or empty one. */
export function flagValues<Flag extends string>(args: readonly string[], flags: readonly Flag[], usage: string): Partial<Record<Flag, string>> {
  const options: Partial<Record<Flag, string>> = {};
  for (let index = 0; index < args.length; index += 2) {
    const flag = args[index] as Flag;
    const value = args[index + 1];
    if (!flags.includes(flag) || !value || value.startsWith("--") || options[flag] !== undefined) throw new Error(usage);
    options[flag] = value;
  }
  return options;
}
