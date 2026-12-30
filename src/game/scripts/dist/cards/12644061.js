// GENERATED from 12644061.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12644061, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you take no battle damage from that battle.",
    operation: async (g) => {
      await kit_op(g, {
        op: "noBattleDamage",
        who: "me",
      });
    },
  });
}, { name: "Advanced Dark" });
