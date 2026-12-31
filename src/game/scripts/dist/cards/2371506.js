// GENERATED from 2371506.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2371506, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When a Spell Card, Trap Card, or monster effect is activated that targets a face-up Xyz Monster(s) on the field: Negate the activation, and if you do, destroy it, then inflict 800 damage to your opponent.",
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
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
}, { name: "Xyz Reflect" });
