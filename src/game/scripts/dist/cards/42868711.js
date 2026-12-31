// GENERATED from 42868711.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42868711, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effect of Spell and Trap Cards controlled by your opponent that target this face-up card on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            kind: "spelltrap",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
}, { name: "Gora Turtle of Illusion" });
