// GENERATED from 85854214.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85854214, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate the activation of a Spell, Trap, or Effect Monster's effect that targets a card(s) in the Graveyard, and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Hero's Rule 2" });
