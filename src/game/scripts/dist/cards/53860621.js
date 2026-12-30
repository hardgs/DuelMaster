// GENERATED from 53860621.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53860621, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 500 ATK/DEF.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 500,
        def: 500,
        dur: "permanent",
      });
    },
  });
}, { name: "Glowing Crossbow" });
