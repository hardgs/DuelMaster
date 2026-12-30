// GENERATED from 4549095.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4549095, (c) => {
  c.ignition({
    range: ["monster"],
    description: "that monster gains 1000 ATK, until the end of this turn.",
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
        atk: 1000,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Battlin' Boxer Counterpunch" });
