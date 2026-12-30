// GENERATED from 24068492.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24068492, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 500 damage to your opponent for each monster they control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Just Desserts" });
