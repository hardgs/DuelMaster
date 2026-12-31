// GENERATED from 1918087.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1918087, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 500 points of damage to your opponent's Life Points during each of his/her Standby Phases.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Minor Goblin Official" });
