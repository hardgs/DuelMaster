// GENERATED from 3717252.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3717252, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can draw 2 cards",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can draw 1 card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Shaddoll Beast" });
