// GENERATED from 56704140.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56704140, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Discard 1 card and declare 1 Attribute.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Geomancer of the Ice Barrier" });
