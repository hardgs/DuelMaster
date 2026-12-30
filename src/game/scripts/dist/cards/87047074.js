// GENERATED from 87047074.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87047074, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 500 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 500,
        def: 0,
        dur: "permanent",
      });
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "all",
        dur: "end_turn",
      });
    },
  });
}, { name: "Inzektor Crossbow - Zektarrow" });
