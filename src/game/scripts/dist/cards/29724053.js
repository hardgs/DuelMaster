// GENERATED from 29724053.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29724053, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Each player can Special Summon a maximum of 3 monsters from the Extra Deck each turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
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
}, { name: "Summon Gate" });
