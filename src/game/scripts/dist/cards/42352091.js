// GENERATED from 42352091.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42352091, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand, and if you do, end the Battle Phase after the Damage Step.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Numeron Wall" });
