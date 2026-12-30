// GENERATED from 32835363.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32835363, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inflict 800 damage to the owner of the monster(s).",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
}, { name: "Cracking" });
