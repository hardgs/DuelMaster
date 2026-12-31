// GENERATED from 58851034.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58851034, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When a Spell Card is activated: Discard 1 Spell; negate the activation, and if you do, destroy it, and if you do that, your opponent cannot activate Spell Cards with that name for the rest of this Duel.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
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
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "spell",
        dur: "end_turn",
      });
    },
  });
}, { name: "Cursed Seal of the Forbidden Spell" });
