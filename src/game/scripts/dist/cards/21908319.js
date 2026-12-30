// GENERATED from 21908319.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21908319, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 1000 damage to the player who destroyed this Set card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Kozaky's Self-Destruct Button" });
