// GENERATED from 6544078.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6544078, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand by removing from play 1 Spirit monster from your hand.",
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
}, { name: "Izanagi" });
