// GENERATED from 8233522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(8233522, (c) => {
  c.quick({
    range: ["monster"],
    description: "banish those targets.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 0,
          max: 2,
        },
        where: "grave",
        who: "opponent",
        filter: {
          where: "grave",
          who: "opponent",
          kind: "monster",
          attribute: "LIGHT",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Ally of Justice Cycle Reader" });
