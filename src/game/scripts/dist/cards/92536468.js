// GENERATED from 92536468.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92536468, (c) => {
  c.ignition({
    range: ["spell"],
    description: "You can destroy this card, and if you do, any effect that would inflict damage to a player this turn increases their LP by the same amount, instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand",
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
}, { name: "D/D/D Rebel King Leonidas" });
