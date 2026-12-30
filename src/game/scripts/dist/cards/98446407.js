// GENERATED from 98446407.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98446407, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 1 \"Sacred Phoenix of Nephthys\" from your hand or Deck.",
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
            names: ["sacred phoenix of nephthys"],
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
}, { name: "Hand of Nephthys" });
