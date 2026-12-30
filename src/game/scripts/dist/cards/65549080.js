// GENERATED from 65549080.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65549080, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand by returning 1 face-up \"Mist Valley\" monster you control to the hand.",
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
}, { name: "Mist Condor" });
