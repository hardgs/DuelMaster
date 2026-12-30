// GENERATED from 25158975.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25158975, (c) => {
  c.ignition({
    range: ["monster"],
    description: "inflict 2000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "opponent",
      });
    },
  });
}, { name: "Destiny HERO - Destro-Dogma" });
