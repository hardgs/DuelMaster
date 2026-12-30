// GENERATED from 13803864.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13803864, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon as many \"Mokey Mokey\" as possible from your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["mokey mokey"],
          },
          n: {
            min: 1,
            max: 99,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Mokey Mokey King" });
