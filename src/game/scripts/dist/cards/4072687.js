// GENERATED from 4072687.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4072687, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If you control a Spellcaster monster: Special Summon 1 \"Fortune Fairy\" monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["fortune fairy"],
            race: "Fairy",
            kind: "monster",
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
}, { name: "Unacceptable Result" });
