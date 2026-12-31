// GENERATED from 81059524.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81059524, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card destroys an opponent's monster by battle and sends it to the Graveyard: Inflict 500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Each time a Normal or Quick-Play Spell Card resolves, this card gains 200 ATK until the end of this turn.",
    stat: {
      atk: 200,
    },
  });
}, { name: "Des Volstgalph" });
