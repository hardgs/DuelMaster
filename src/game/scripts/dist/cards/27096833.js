// GENERATED from 27096833.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(27096833, (c) => {
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_all"],
    description: "Your opponent cannot activate cards or effects in response to this effect's activation.",
  });
  c.ignition({
    range: ["monster"],
    description: "destroy it, and if you do, Special Summon this card.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Borreload Liberator Dragon" });
