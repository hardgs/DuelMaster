// GENERATED from 73640163.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(73640163, (c) => {
  c.ignition({
    range: ["monster"],
    description: "it gains 600 ATK until the end of the turn, and you gain 600 LP.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          names: ["penguin"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 600,
        def: 0,
        dur: "end_turn",
      });
    },
  });
}, { name: "Penguin Cleric" });
