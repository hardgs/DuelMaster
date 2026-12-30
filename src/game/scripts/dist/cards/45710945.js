// GENERATED from 45710945.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45710945, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand to either field.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Galaxy-Eyes Tachyon Primal" });
