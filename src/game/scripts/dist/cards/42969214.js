// GENERATED from 42969214.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42969214, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card cannot attack the turn you activate this effect.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
}, { name: "Aye-Iron" });
