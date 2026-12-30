// GENERATED from 55063681.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55063681, (c) => {
  c.ignition({
    range: ["monster"],
    description: "It gains 400 ATK while you control this face-up card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 400,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Power Supplier" });
