// GENERATED from 20264508.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20264508, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inflict 400 damage to your opponent for each monster they control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "opponent",
      });
    },
  });
}, { name: "Thunder Short" });
