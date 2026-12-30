// GENERATED from 86742443.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86742443, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Royal Writ of Taxation" });
