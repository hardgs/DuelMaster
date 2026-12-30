// GENERATED from 89974735.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89974735, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 400 damage to your opponent for each card discarded.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "opponent",
      });
    },
  });
}, { name: "Burgundy the Magic Elf" });
