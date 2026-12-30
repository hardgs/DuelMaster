// GENERATED from 75457624.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(75457624, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 1 \"Ritual Beast\" monster from your Extra Deck, ignoring its Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["ritual beast"],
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
}, { name: "Ritual Beast's Bond" });
