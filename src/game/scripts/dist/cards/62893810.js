// GENERATED from 62893810.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62893810, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Once per turn: You can roll a six-sided die, then apply the result.\n● 1: Look at your opponent's hand, also discard 1 card from their hand.\n● 2, 3, 4, 5: Discard 1 card.\n● 6: Discard your entire hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Dicelops" });
