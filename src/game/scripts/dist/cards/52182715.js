// GENERATED from 52182715.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52182715, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card on the field is destroyed: The controller targets 1 Spell/Trap Card they control; return that target to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Green Duston" });
