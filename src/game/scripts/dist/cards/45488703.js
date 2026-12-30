// GENERATED from 45488703.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45488703, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card, but banish it when it leaves the field.",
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
}, { name: "NT8000 - SIRIUS" });
