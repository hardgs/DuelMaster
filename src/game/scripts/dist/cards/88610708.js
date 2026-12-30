// GENERATED from 88610708.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88610708, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 1000 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 1000,
        def: 0,
        dur: "permanent",
      });
      await kit_op(g, {
        op: "noBattleDamage",
        who: "me",
      });
    },
  });
}, { name: "Bashing Shield" });
