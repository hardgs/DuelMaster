// GENERATED from 2414168.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2414168, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand, and if you do, it gains ATK equal to the damage you took.",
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
}, { name: "Interrupt Resistor" });
