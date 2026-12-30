// GENERATED from 9925982.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(9925982, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 2 \"Blackwing - Black Crest Tokens\" (Winged Beast-Type/DARK/Level 2/ATK 0/DEF 800).",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "sent_to_grave",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            attribute: "DARK",
            names: ["blackwing - black crest tokens"],
            level: 2,
            atk: 0,
            isToken: true,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Black Wing Revenge" });
