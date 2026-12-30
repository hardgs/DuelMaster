// GENERATED from 15981690.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15981690, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 1000 ATK during damage calculation only.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 1000,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Carboneddon" });
