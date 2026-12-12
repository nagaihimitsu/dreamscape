import { createHash } from "node:crypto";
import { mkdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import path from "node:path";
import { flagValues } from "./cli-args";
import { errorText } from "./cli-error";

// npx tsx scripts/irodori-tag-table.ts --from <tags.csv>: the Irodori-TTS tag list (docs/tags.csv of
// https://github.com/Aratako/Irodori-TTS, "tag,tier" rows) sorted into the heroine voice's table of tags, one file per
// feeling or sound in authoring/irodori_tags/, with its README.md (ORDERING_MANUAL.md 3.5.3). Every tag of the list is
// in at least one file (other.txt holds those no group's words match); a tag whose words match several groups is in
// each. In a file the most detailed wording comes first: more words, then longer, then the rarer tier, then the alphabet.

// kind: 形 = the shape of the sound (pitch contour, length, speed, strength, loudness), the first thing a tag says;
// 音 = sounds put where they happen; 声 = the state of the voice; 気持ち = feelings, which the 演技 mostly carries.
type Kind = "形" | "音" | "声" | "気持ち";
type Group = { readonly file: string; readonly name: string; readonly kind: Kind; readonly words: RegExp; readonly except?: RegExp };

// A shape group leaves out the tags that name a sound (a quick inhale, a drawn-out sigh): they are in the sound groups,
// and in a shape group they would bury the wordings of the shape itself.
const soundWords = /\b(gasp|inhal|exhal|sigh|breath\b|breaths\b|giggl|chuckl|laugh|cry|cries|crying|moan|whimper|sob|slurp|suck|mouth|squeal|squeak|vocaliz|hum\b|hums\b|humming|groan|pant|scream|shriek|wail|whine|whin|grunt|kiss|lick|cough|sniff|snort)/;

// Word starts (\b) of the English words that put a tag in a group. Plural and -ing/-ed/-ly forms are covered by the start.
const groups: readonly Group[] = [
  { file: "contour", except: soundWords, name: "抑揚（上がる・下がる・平坦・一本調子・節をつける）", kind: "形", words: /\b(rising|falling|upward|downward|upturn|uptalk|inflect|intonat|lilt|sing-song|singsong|monoton|flat\b|flatly|flatten|deadpan|toneless|affectless|expressionless|drone|droning|cadence|level tone|pitch rises|pitch drops)/ },
  { file: "length_cut", except: soundWords, name: "長さ・切り方（伸ばす・短く切る・途切れる・消える）", kind: "形", words: /\b(drawl|drawn|drawing out|linger|elongat|stretch|prolong|sustained|dragging|clipped|staccato|abrupt|curt|terse|cut off|cut short|cutting off|cut-off|choppy|trail|fade|fading|unfinished|suspended|syllable|separat|spaced|segmented|fragmented|percussive|shorter|longer|one-word|single word)/ },
  { file: "speed", except: soundWords, name: "速さ・間合い・流れ（速い・ゆっくり・ためる・たたみかける・切り替える）", kind: "形", words: /\b(fast|rapid|quick|rush|hurr|brisk|slow|measured|rhythm|pace|paced|leisure|deliberat|halting|tempo|accelerat|decelerat|build|escalat|crescendo|stagger|smooth|flowing|fluent|run-on|sluggish|rhythmic|transition|changing the subject|shifting|listing|enumerat|repetitive|pulsing|swaying|concluding|wrapping up|rolled r)/ },
  { file: "emphasis", except: soundWords, name: "強調・強弱（はっきり・強める・言い切る・軽く流す）", kind: "形", words: /\b(emphat|emphas|stress|punch|punctuat|articulat|enunciat|crisp|distinct|precis|pointed|firm|declar|decisive|definitiv|matter-of-fact|understat|offhand|throwaway|nonchalant|casual|light\b|lightly|plain\b|plainly|blunt|straightforward)/ },
  { file: "smile_warm", name: "ほほえみ・あたたかさ・やさしさ", kind: "気持ち", words: /\b(smil|grin|beam|warm|gentl|kind|friendl|pleasant|sooth|reassur|comfort|caring|welcom|sympath|encourag|cozy|nurtur|motherly|patient|compassion|empath|understanding|supportive|helpful|hospitable|genial|hearty|jovial|commiserat|protective|coddl|indulgent|accepting|trusting|obliging|cooperative|accommodat|placat|prais|approv|congratulat)/ },
  { file: "happy_bright", name: "うれしい・はずむ・元気", kind: "気持ち", words: /\b(cheerful|cheery|happ|joy|delight|excit|elat|thrill|bright|bubbl|bounc|upbeat|lively|energ|enthusias|eager|gidd|glee|jubil|exuber|spirited|animat|perk|chirp|pleased|satisf|content|sunny|buoyant|vivac|zest|ecsta|euphor|overjoy|lighthearted|light-hearted|optimis|carefree|breezy|blissful|refresh|celebrat|fired up|feisty|rousing|boisterous|livelier|gushing|hopeful|hope|savoring|relish)/ },
  { file: "relief_calm", name: "落ち着き・ほっとする・ふつうの会話", kind: "気持ち", words: /\b(calm|compos|steady|relax|relie|evenly|even-toned|neutral|matter-of-fact|conversation|casual|natural|plain|measured|poised|collected|level|easygoing|laid-back|laid back|serene|tranquil|peace|placid|unhurried|mellow|chill|everyday|ordinary|normal|grounded|settled|steadier|unbothered|nonchalant|offhand|colloquial|chatty|folksy|practical|pragmatic)/ },
  { file: "tease_playful", name: "からかい・いたずら・すまし顔", kind: "気持ち", words: /\b(teas|playful|mischiev|cheek|sly|smug|impish|coy|tongue-in-cheek|mock|banter|sass|cocky|knowing|wink|naught|bratt|prank|jest|joking|joke|kidding|facetious|whimsical|quirky|silly|goofy|cute|cutesy|taunt|gloat|coquett|derisive|sneer|feign|innocent|swagger|scheming|calculat|gossip|mimick|exaggerat|stylized)/ },
  { file: "laugh", name: "笑い（笑う言い方と笑い声）", kind: "気持ち", words: /\b(laugh|giggl|chuckl|snicker|titter|cackl|chortl|guffaw|amus|bemus|tickl|mirth|snigger|ha-ha|haha|hehe|tee-hee)/ },
  { file: "surprise", name: "驚き・あっけにとられる", kind: "気持ち", words: /\b(surpris|startl|astonish|amaz|shock|stun|disbelie|incredul|wow|dumbfound|aback|flabbergast|stupef|jolt|alarm|unexpect|speechless|agape|appalled|dismay)/ },
  { file: "realize_wonder", name: "はっとする・気づく・感心する・見とれる", kind: "気持ち", words: /\b(realiz|realis|dawn|sudden|epiphan|recogni|aha|awe|admir|impress|marvel|moved|touched|touching|reveren|enchant|dream|grateful|gratitude|thank|apprecia|inspir|rapt|fascinat|captivat|spellbound|wonder|wondrous|mesmer|transfix|enthrall|overwhelm|noticing|recall|remember|recollect|piecing things|reasoning|deductive|observ)/ },
  { file: "shy", name: "照れ・恥ずかしさ・はにかみ", kind: "気持ち", words: /\b(shy|bashful|embarrass|fluster|sheepish|coy|abash|blush|self-conscious|awkward|demure|mortif|squirm|tongue-tied|timid|ashamed|vulnerable|fragile|guilt|self-deprecat|self-aware)/ },
  { file: "serious", name: "真剣・決意・まっすぐ", kind: "気持ち", words: /\b(serious|earnest|resolut|resolv|determin|firm|solemn|sincer|grave|stern|decisiv|steadfast|intent|focus|purpose|unwaver|grim|weight|frank|honest|straightforward|direct|candid|heartfelt|genuine|devot|committed|conviction|unflinch|brave|courag|bold|fervent|impassion|definitive|conclusive|unyielding|controlled|methodical|clinical|evaluative|confirming|clarifying)/ },
  { file: "worry_fear", name: "心配・不安・こわい・あわてる", kind: "気持ち", words: /\b(worr|concern|anxi|nervous|uneas|apprehens|timid|fear|scare|afraid|frighten|panic|tens|jitter|dread|alarm|distress|frantic|fret|agitat|on edge|edgy|skittish|insecur|hurr|rush|urgen|desperat|uncomfort|unsettl|terrif|horrif|petrif|spook|creep|ominous|threat|menac|sinister|eerie|intimidat|foreboding|troubled|restless|hysteric|helpless|daunted|unhinged|maniac|distracted|disoriented|anguish|agoniz)/ },
  { file: "sad_lonely", name: "悲しみ・さびしさ・なつかしさ・傷つく", kind: "気持ち", words: /\b(sad|melanchol|wistful|sorrow|mourn|tear|cry|crie|sob|lonel|lone|grief|griev|heartbr|heartache|nostalg|longing|yearn|forlorn|somber|sombre|gloom|deject|downcast|downhearted|despair|despond|regret|remorse|hurt|pain|wound|bittersweet|reminisc|blue|unhapp|miser|wretch|desolat|hopeless|disappoint|dishearten|crestfallen|glum|morose|tragic|pitiful|pity|plaintive|poignant|sentimental|weep|empty|hollow|lost|defeated|deflated|drained|discourag|disillusion|underwhelm|rueful|listless|drooping|anguish|guilt)/ },
  { file: "angry_sulky", name: "怒り・不満・すねる・言い返す", kind: "気持ち", words: /\b(angr|anger|annoy|irrit|frustrat|indign|sulk|pout|huff|grumbl|grouch|bitter|resent|furious|fury|rage|raging|irate|cross|crank|grump|petul|peev|vex|livid|scold|chid|reproach|accus|confront|defian|defens|protest|complain|whin|snap|snarl|hostil|aggress|heated|incens|outrag|seeth|fuming|irk|displeas|disgrunt|argu|retort|rebuk|admonish|nag|bicker|spite|tantrum|stubborn|obstinat|curt|enraged|ferocious|vengeful|vindictive|harsh|biting|offended|jealous|envious|possessive|obsess|upset|judgmental|critical|disapprov|dissatisf|reprimand|demanding|impatient|aggriev|brash)/ },
  { file: "wry_weary", name: "あきれ・苦笑い・皮肉・うんざり", kind: "気持ち", words: /\b(exasperat|wry|dry|deadpan|sarcas|iron|weary|resign|jaded|unimpress|skeptic|sceptic|dismiss|scoff|sardon|eye-roll|bored|boredom|disgust|disdain|contempt|scorn|cynic|unamus|tired of|fed up|long-suffer|incredul|droll|flat|monoton|tongue-in-cheek|grudg|reluct|underwhelm|unenthusiastic|derisive|sneer|unbothered|offhand|nonchalant|conced|concessive)/ },
  { file: "love_sweet", name: "甘え・愛情・恋しさ", kind: "気持ち", words: /\b(affection|loving|love|intimat|tender|sweet|coax|flirt|romantic|ador|longing|yearn|doting|coo\b|cooing|honey|fond|endear|cuddl|infatuat|lovesick|wooing|charm|cajol|plead|beg|wheedl|pamper|sugary|saccharin|smitten|lovestruck|devot|cherish|baby|clingy|needy|whiny|enticing|inviting|swoon|savoring|coddl|indulgent|trusting|yielding|appealing|imploring|prayerful)/ },
  { file: "sensual", name: "色っぽさ・誘い・性的な声", kind: "気持ち", words: /\b(seduc|sensual|sultr|allur|erotic|lust|arous|horn|orgasm|climax|sexual|sexy|lewd|lascivious|naught|passion|desir|tempt|provocat|suggestive|bedroom|pleasur|ecsta|moan|kink|carnal|steamy|flirt|lecher|leer|sleazy|enticing|languid|hypnotic|swoon|asmr|close-mic)/ },
  { file: "think_question", name: "考える・迷う・問いかける・ためらう", kind: "気持ち", words: /\b(thought|ponder|contempl|hesit|uncertain|unsure|musing|muse|reflect|puzzl|confus|curio|curious|question|inquir|inquis|wonder|intrigu|specul|doubt|ambival|tentativ|deliberat|consider|think|mull|probing|probe|analy|perplex|baffl|bewilder|quizzical|hmm|introspect|pensive|indecis|vague|unclear|ask|query|interrog|rhetorical|suspicio|wary|cautio|searching|recall|remember|recollect|reconsider|piecing|reasoning|deductive|evaluative|calculating|distracted|conflicted|seeking confirmation|suggesting|prompting)/ },
  { file: "quiet_whisper", name: "大きさ：小声・ささやき・つぶやき・静か", kind: "形", words: /\b(whisper|hush|quiet|murmur|mutter|soft|low|under |under-|muffl|faint|mumbl|subdued|sotto|barely|near-whisper|restrain|understat|lower|aside|private|confid|secret|conspirat|meek|inward|close-mic|asmr|stifled|suppressed|indistinct|delicate|frail|shush)/ },
  { file: "breathy", name: "息まじりの声", kind: "声", words: /\b(breathy|breathily|airy|breath-filled|breathless)/ },
  { file: "loud_strong", name: "大きさ：強く・張る・呼びかける・叫ぶ", kind: "形", words: /\b(shout|yell|exclaim|exclamat|loud|emphat|forceful|force\b|project|scream|shriek|holler|bellow|roar|call|command|assert|bold|boom|insist|urgen|intens|fierce|power|strong|vigor|punch|declar|announc|cheering|rally|chant|outburst|burst|blurt|belt|raised|raising|stress|emphas|punctuat|strident|vehement|vocifer|declamatory|oratorical|explosive|boisterous|rousing|harsh)/ },
  { file: "proud_confident", name: "得意・自信・いばる・きっぱり", kind: "気持ち", words: /\b(confident|confidence|proud|pride|smug|boast|brag|triumph|haught|condescend|arrogan|cocky|superior|self-satisf|self-assur|assur|assert|bossy|authorit|command|regal|pomp|lofty|grand\b|grandiose|dignif|majest|noble|imperious|domineer|victor|accomplish|satisf|show-off|showing off|showy|smart|clever|know-it-all|patroniz|decisiv|certain|sure|self-important|magnanimous|opinionated|dominant|imposing|swagger|gloat|unapologetic|definitive|convinced|self-convincing|self-justifying)/ },
  { file: "polite_reserved", name: "ていねい・かしこまる・控えめ", kind: "気持ち", words: /\b(polite|formal|courteous|respect|deferen|humbl|humility|apolog|proper|professional|polish|refin|dignif|reserved|tact|diplomat|careful|cautio|modest|meek|demure|obedient|submissive|servil|sorry|gracious|graceful|elegant|well-mannered|customer|service|honorific|business|official|dutiful|compliant|obliging|helpful|advis|hospitable|procedural|addressing someone)/ },
  { file: "distant_cold", name: "よそよそしい・冷たい・気まずい・そっけない", kind: "気持ち", words: /\b(guard|distant|aloof|cold|cool|detach|indifferen|curt|terse|flat|clipped|frost|icy|chill|blunt|brusque|stiff|awkward|wary|suspicio|reluct|withdrawn|reticent|evasive|dismiss|apath|emotionless|unemotion|monoton|robotic|mechanical|deadpan|disinterest|uninterest|stoic|impassive|expressionless|blank|hollow|numb|stony|unfriendly|uncomfort|unenthusiastic|unbothered|offhand|nonchalant|clinical|listless)/ },
  { file: "stammer", name: "言いよどむ・つかえる・言い直す", kind: "声", words: /\b(stammer|stutter|halt|falter|stumbl|hesitat|tongue-tied|fumbl|choppy|broken|correct|self-correct|backtrack|restart|false start|filler|um\b|uh\b|er\b|erm\b|trail|mumbl|garbl|slur|inarticulat|incoheren|babbl|rambl|self-interrupting|searching for words|unfinished|cutting off|cut-off|hitch)/ },
  { file: "storytelling", name: "語り・説明・読み上げ・演じる・歌う", kind: "声", words: /\b(narrat|storytell|story|read\b|reading|reads\b|recit|explan|explain|instruct|informative|informational|announc|broadcast|news|report|host\b|hosting|hosted|commentar|lectur|present|quot|act\b|acted|acting|theatric|dramatic|perform|mock|imitat|impersonat|character|role|poetic|poem|verse|sing\b|singing|sung|song|chant|rap\b|rapping|cheerlead|sport|tutorial|educat|teach|guid|tour|advert|commercial|promo|sales|podcast|radio|tv\b|documentar|audiobook|dialogue|monologue|script|stage|voice-over|voiceover|dubbed|dubbing|anime|cartoon|game|villain|hero|fairy|bedtime|lullab|nurser|illustrative|descriptive|demonstrative|didactic|sermon|recount|listing|enumerat|advisory|advising|procedural|system-like|mimick|declamatory|oratorical|exaggerated|prayerful|confessional|parenthetical)/ },
  { file: "voice_quality", name: "声の質・高さ・年ごろ（声そのもの）", kind: "声", words: /\b(high-pitch|high pitch|higher-pitch|higher pitch|low-pitch|low pitch|lower-pitch|deep|nasal|rasp|husk|gravel|hoarse|creak|vocal fry|squeak|shrill|pierc|child|girl|boyish|baby|elder|old\b|older|young|youthful|falsetto|resonan|velvet|silk|smok|throaty|guttural|growl|rough|gruff|scratch|robot|kitten|chipmunk|helium|bass|bariton|tenor|alto|soprano|mature|feminine|masculine|androgyn|tomboy|lisp|reedy|tinny|metallic|timbre|chest voice|head voice|vibrato|twang|higher voice|lighter voice|aged|glottal|sibilant|aspirated|plosive|unvoiced|voiced|congested|gurgling|cat-like|crisp|clearer)/ },
  { file: "tremble_strain", name: "声のふるえ・つまる・力む", kind: "声", words: /\b(trembl|shak|quiver|waver|tremul|unsteady|chok|strain|tight|constrict|squeez|catch|crack|break|wobbl|vibrat|jitter|effort|exert|tens|grit|clench|forced|labor|struggl|wince|pained|grimac|quaver|shudder|tremor|flutter|spasm|hitch|ragged|wincing)/ },
  { file: "body_state", name: "体の具合（眠い・疲れ・酔い・痛い・寒い）", kind: "声", words: /\b(sleep|drows|grogg|tired|exhaust|fatigu|weak|drunk|tips|slurr|sick|ill\b|nause|pain|pained|hurt|ache|wound|winded|out of breath|labor|exert|effort|dizz|daz|woozy|fever|shiver|chatter|freez|sweat|hungry|thirst|stuffed|yawn|waking|wake|injur|agony|torment|suffer|limp|sore|half-asleep|unwell|queasy|congested|drained|frail|laboured|sluggish|refreshed|alert|restless)/ },
  { file: "breath", name: "音：息（吸う・吐く・息切れ）", kind: "音", words: /\b(breath(?!y|ily)|inhal|exhal|intake|pant|huff|puff|wheez|winded|respir|hyperventil)/ },
  { file: "gasp", name: "音：息をのむ", kind: "音", words: /\b(gasp)/ },
  { file: "sigh", name: "音：ため息", kind: "音", words: /\b(sigh)/ },
  { file: "pause", name: "音：間・沈黙", kind: "音", words: /\b(pause|silen|beat\b|beats\b|stop|break\b|breaks\b|hesitation|wait|hold|lull|gap|still)/ },
  { file: "cry_sound", name: "音：泣き声・すすり泣き・鼻をすする", kind: "音", words: /\b(sob|sniff|whimper|wail|cry|crie|weep|tear|blubber|sniv|bawl|howl|keen|lament|chok)/ },
  { file: "voice_sound", name: "音：うなる・うめく・声をもらす・叫び声", kind: "音", words: /\b(groan|moan|grunt|whin|squeal|squeak|yelp|shriek|scream|growl|purr|cooing|vocaliz|noise|cry out|outcry|yell|holler|whoop|cheering|exclamat|interject|grumbl|whimper|mewl|meow|bark|hiss|squawk|screech|wail|howl|yowl|(ugh|oof|ow|ouch|eek|aah|ooh|ahh|oh|wow|yay|huh|hm+|m+|uh|um)\b)/ },
  { file: "hum_sing", name: "音：鼻歌・歌・口笛・あいづち", kind: "音", words: /\b(hum|sing\b|singing|song|melod|tune|whistl|la-la|lalala|chant|croon|warbl|yodel|lullab|affirm|agree|acknowledg|backchannel|assent|nod|uh-huh|mm-hmm|mhm|(yeah|yes|no|okay)\b|filler)/ },
  { file: "mouth_sound", name: "音：口・のど・鼻の音（舌打ち・飲みこむ・せき・あくび・キス）", kind: "音", words: /\b(click|smack|lip|tongue(?!-in)|swallow|gulp|kiss|suck|slurp|lick|chew|wet|mouth|throat|cough|hiccup|sneez|yawn|spit|gag|retch|burp|belch|tsk|tut\b|pop|smooch|munch|crunch|sip|drink|eat|nom\b|drool|saliva|teeth|gargl|snore|snort|sniff|nose|nostril|shush|gurgl|glottal)/ },
];
const restFile = "other";
const restName = "そのほか（どのまとまりにも当たらない語）";

const usage = "使い方: npx tsx scripts/irodori-tag-table.ts --from Irodori-TTSのdocs/tags.csv";
type Tag = { readonly tag: string; readonly tier: number };

function readTags(text: string): Tag[] {
  const [header, ...rows] = text.split(/\r?\n/).filter((row) => row.trim());
  if (header.trim() !== "tag,tier") throw new Error(`tags.csv の頭が「tag,tier」ではありません：${header}`);
  return rows.map((row) => {
    const comma = row.lastIndexOf(",");
    const tier = Number(row.slice(comma + 1));
    if (comma < 1 || ![1, 2, 3].includes(tier)) throw new Error(`読めない行：${row}`);
    return { tag: row.slice(0, comma).trim(), tier };
  });
}

const wordCount = (tag: string) => tag.split(/[\s-]+/).filter(Boolean).length;
// The most detailed wording first.
const detailedFirst = (left: Tag, right: Tag) =>
  wordCount(right.tag) - wordCount(left.tag) || right.tag.length - left.tag.length || right.tier - left.tier || left.tag.localeCompare(right.tag);

function groupFile(name: string, tags: readonly Tag[]): string {
  const lines = [`# ${name}（${tags.length}語）`, "", "細かい言い方（語の多いもの・長いもの）が先、短い語が後。語の後ろの数字は tier（1 よく学習した語・3 まれな語）。"];
  let words = 0;
  for (const tag of tags) {
    const count = wordCount(tag.tag);
    if (count !== words) {
      words = count;
      lines.push("", `## ${count}語`, "");
    }
    lines.push(`${tag.tag}\t${tag.tier}`);
  }
  return `${lines.join("\n")}\n`;
}

type Count = { readonly file: string; readonly name: string; readonly kind: string; readonly count: number };

function readme(source: string, total: number, counts: readonly Count[]): string {
  const rows = (kind: string) => counts.filter((count) => count.kind === kind).map((count) => `| [${count.file}.txt](${count.file}.txt) | ${count.name} | ${count.count} |`);
  return [
    "# ヒロインの声のタグの表（Irodori-TTS v5）",
    "",
    "ヒロインの声の依頼書の「入力：」に書くタグ（`[…]`）を選ぶ表です。使い方は[発注マニュアルの3.5.3](../ORDERING_MANUAL.md#353-入力本文とタグ)にあります。",
    "",
    `- 元：Irodori-TTS のタグの一覧（[docs/tags.csv](https://github.com/Aratako/Irodori-TTS/blob/main/docs/tags.csv)、${total}語。SHA-256 \`${source}\`）。モデルが学習でよく見た言い方の一覧で、性的な声の語も入っています。`,
    "- 一覧の語を全部、音の形・音・声の具合・気持ちのまとまりに分けました。英語の語の頭で分けたので、1つの語が、当たるまとまりの全部に入っています（例：`soft breathy giggle` は「笑い」「息まじりの声」「小声」）。どのまとまりにも当たらない語は `other.txt` にあります。",
    "- どのファイルも、細かい言い方（語の多いもの・長いもの）が先、短い語が後です。tier は語の後ろの数字です（1 よく学習した語・2・3 まれな語）。",
    "- 開く順：行を言い方の変わる所で区切り、区切りごとに、まず「音の形」から選び、隣の区切りと形をはっきり変えます。音は鳴る所に置きます。気持ちは演技に書き、タグには、区切りで気持ちが変わるときだけ入れます（発注マニュアルの3.5.3）。",
    "- このフォルダは `npx tsx scripts/irodori-tag-table.ts --from <tags.csv>` が作ります。手で直さず、一覧が新しくなったら作り直します。",
    "",
    "## 音の形（抑揚・長さ・速さ・強さ・大きさ。まずここから選ぶ）",
    "",
    "| ファイル | まとまり | 語 |",
    "| --- | --- | --- |",
    ...rows("形"),
    "",
    "## 音（その音がする所に置く）",
    "",
    "| ファイル | まとまり | 語 |",
    "| --- | --- | --- |",
    ...rows("音"),
    "",
    "## 声の具合",
    "",
    "| ファイル | まとまり | 語 |",
    "| --- | --- | --- |",
    ...rows("声"),
    "",
    "## 気持ち（ふつうは演技に書く。区切りで気持ちが変わるときだけ）",
    "",
    "| ファイル | まとまり | 語 |",
    "| --- | --- | --- |",
    ...rows("気持ち"),
    "",
    "## そのほか",
    "",
    "| ファイル | まとまり | 語 |",
    "| --- | --- | --- |",
    ...rows("そのほか"),
    "",
    "## 一覧の著作権",
    "",
    "Irodori-TTS のタグの一覧は MIT License です。",
    "",
    "```text",
    license,
    "```",
    "",
  ].join("\n");
}

const license = `MIT License

Copyright (c) 2026 Aratako

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.`;

try {
  const from = flagValues(process.argv.slice(2), ["--from"], usage)["--from"];
  if (!from) throw new Error(usage);
  const text = readFileSync(path.resolve(from));
  const tags = readTags(text.toString("utf8"));
  const out = path.resolve("authoring/irodori_tags");
  rmSync(out, { recursive: true, force: true });
  mkdirSync(out, { recursive: true });
  const matched = new Set<string>();
  const counts: Count[] = [];
  for (const group of groups) {
    const members = tags.filter((tag) => group.words.test(tag.tag.toLowerCase()) && !group.except?.test(tag.tag.toLowerCase())).sort(detailedFirst);
    for (const member of members) matched.add(member.tag);
    writeFileSync(path.join(out, `${group.file}.txt`), groupFile(group.name, members));
    counts.push({ file: group.file, name: group.name, kind: group.kind, count: members.length });
  }
  const rest = tags.filter((tag) => !matched.has(tag.tag)).sort(detailedFirst);
  writeFileSync(path.join(out, `${restFile}.txt`), groupFile(restName, rest));
  counts.push({ file: restFile, name: restName, kind: "そのほか", count: rest.length });
  writeFileSync(path.join(out, "README.md"), readme(createHash("sha256").update(text).digest("hex"), tags.length, counts));
  console.log(`タグ ${tags.length}語 → ${path.relative(process.cwd(), out)}/（${counts.length}ファイル。どのまとまりにも当たらない語 ${rest.length}）`);
} catch (error) {
  console.error(errorText(error));
  process.exit(1);
}
