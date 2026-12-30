// GENERATED from 37310367.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37310367, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand in Attack Position, and if you do, it cannot be destroyed by battle this turn.",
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
  c.ignition({
    range: ["monster"],
    description: "You can negate the effects of both that Cyberse monster you control and that opponent's monster until the end of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Lockout Gardna" });
