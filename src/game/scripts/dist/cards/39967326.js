// GENERATED from 39967326.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(39967326, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon it, but it cannot declare an attack this turn",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["earthbound immortal"],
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
      await kit_op(g, {
        op: "noBattleDamage",
        who: "opponent",
      });
    },
  });
}, { name: "Revival of the Immortals" });
