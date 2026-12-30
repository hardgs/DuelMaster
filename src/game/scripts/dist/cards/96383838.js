// GENERATED from 96383838.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(96383838, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon them from the Graveyard.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 3,
          max: 3,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          levelMax: 2,
          isNormal: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Tri-Wight" });
