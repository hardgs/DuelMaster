// GENERATED from 55099248.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(55099248, (c) => {
  c.ignition({
    range: ["monster"],
    description: "this card gains 100 ATK x the Level of that monster, until the End Phase.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 100,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Naturia Strawberry" });
