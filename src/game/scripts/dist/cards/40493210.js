// GENERATED from 40493210.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(40493210, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon those monsters in Defense Position",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 0,
          max: 2,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["magikey"],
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
        pos: "defense",
      });
    },
  });
}, { name: "Magikey Locking" });
