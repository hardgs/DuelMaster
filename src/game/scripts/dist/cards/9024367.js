// GENERATED from 9024367.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9024367, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card cannot attack directly, and can only attack Dragon-Type monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "cannot_attack",
        dur: "permanent",
      });
    },
  });
}, { name: "Galaxy Dragon" });
