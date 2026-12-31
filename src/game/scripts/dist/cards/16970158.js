// GENERATED from 16970158.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16970158, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When your opponent activates \"Monster Reborn\": Negate the effect of that \"Monster Reborn\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["monster reborn"],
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
}, { name: "Call of the Grave" });
