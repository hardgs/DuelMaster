// GENERATED from 27346636.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(27346636, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "(You do not use \"Polymerization\".) During either player's turn, when a Spell/Trap Card is activated: You can discard 1 card; negate the activation and destroy it.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
    },
  });
}, { name: "Gladiator Beast Heraklinos" });
