// GENERATED from 25725326.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25725326, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a \"Prank-Kids\" monster you control would Tribute itself to activate its effect during your opponent's turn, you can banish this card you control or from your GY instead.",
    condition: (g) => {
      return !((g.isMyTurn != null && g.isMyTurn !== false));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Prank-Kids Meow-Meow-Mu" });
