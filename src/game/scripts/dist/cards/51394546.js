// GENERATED from 51394546.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51394546, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 100 damage to your opponent for each card in their Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 100,
        who: "opponent",
      });
    },
  });
}, { name: "Cemetary Bomb" });
