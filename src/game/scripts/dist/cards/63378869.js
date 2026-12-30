// GENERATED from 63378869.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63378869, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy that opponent's monster, and if you do, both players take damage equal to its original ATK",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Aiza the Dragoness of Deranged Devotion" });
