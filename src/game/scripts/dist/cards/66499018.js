// GENERATED from 66499018.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66499018, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Flame Tiger" });
