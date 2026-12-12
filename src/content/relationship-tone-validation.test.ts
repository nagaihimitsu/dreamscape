import { describe, expect, it } from "vitest";
import { RELATIONSHIP_TONES } from "../domain/romance-tone";
import { validateRelationshipToneSource } from "../../scripts/ink-validation";

const header = `VAR player_name = ""
VAR heroine_name = ""
VAR romance_result = "neutral"
VAR affection_delta = 0
VAR trust_delta = 0
VAR spark_delta = 0
VAR relationship_tone = "reserved"
VAR relationship_tone_before = "reserved"
VAR relationship_tone_after = "reserved"
`;
const choices = ["a", "b", "c"].map((id) => `* [選択${id} # option: ${id}]
    # profile: attentive
    {romance_result == "positive":
        届いた${id}。
    - else:
        届かなかった${id}。
    }
    -> END
`).join("\n");

describe("relationship tone Ink contract", () => {
  it("accepts every allowed ID in direct comparisons and ignores examples in comments", () => {
    for (const tone of RELATIONSHIP_TONES) {
      const source = `${header}// relationship_tone == "typo"\n{ relationship_tone == "${tone}": 近くを見る。 }\n${choices}`;
      expect(() => validateRelationshipToneSource(source)).not.toThrow();
    }
  });

  it("rejects misspellings, unsupported switches and script-side assignments", () => {
    expect(() => validateRelationshipToneSource(`${header}{ relationship_tone_after == "strianed": 会話 }`))
      .toThrow(/Unknown relationship tone: strianed/);
    expect(() => validateRelationshipToneSource(`${header}{ relationship_tone: - "strianed": 会話 }`))
      .toThrow(/Compare relationship tone/);
    expect(() => validateRelationshipToneSource(`${header}~ relationship_tone = "warm"`))
      .toThrow(/cannot be assigned/);
    expect(() => validateRelationshipToneSource(header.replace('VAR relationship_tone = "reserved"', "VAR relationship_tone = 0")))
      .toThrow(/declared with a quoted allowed ID/);
  });
});
