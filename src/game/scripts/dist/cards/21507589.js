// GENERATED from 21507589.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(21507589, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Discard 1 card to target 2 of your banished Fish, Sea Serpent, or Aqua-Type monsters;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Fish and Swaps" });
