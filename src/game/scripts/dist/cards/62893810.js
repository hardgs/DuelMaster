// GENERATED from 62893810.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62893810, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Look at your opponent's hand",
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Dicelops" });
