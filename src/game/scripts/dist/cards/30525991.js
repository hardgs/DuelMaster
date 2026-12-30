// GENERATED from 30525991.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30525991, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Inflict 500 damage to your opponent each time a monster(s) is Special Summoned from either player's Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Witch Doctor of Sparta" });
