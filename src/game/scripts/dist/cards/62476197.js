// GENERATED from 62476197.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62476197, (c) => {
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
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "opponent",
      });
    },
  });
}, { name: "Achacha Chanbara" });
