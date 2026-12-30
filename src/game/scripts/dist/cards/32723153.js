// GENERATED from 32723153.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32723153, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 200 damage to your opponent for each Spell Card in your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 200,
        who: "opponent",
      });
    },
  });
}, { name: "Magical Explosion" });
