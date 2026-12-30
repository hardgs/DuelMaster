// GENERATED from 65338781.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(65338781, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "Special Summon 1 \"Archfiend\" monster from your hand, Deck, or Graveyard.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "spell",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["archfiend"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Skilled Red Magician" });
