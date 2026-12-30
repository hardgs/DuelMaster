// GENERATED from 95084054.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95084054, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "inflict 600 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 600,
        who: "opponent",
      });
    },
  });
}, { name: "Wattcannon" });
