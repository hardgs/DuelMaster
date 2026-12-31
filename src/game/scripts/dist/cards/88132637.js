// GENERATED from 88132637.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88132637, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "While you control another Fiend monster, negate the effects of Flip monsters destroyed by battle with this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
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
}, { name: "Twin-Headed Wolf" });
