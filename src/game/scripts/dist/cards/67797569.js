// GENERATED from 67797569.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67797569, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can draw 2 cards, then, if you have a FIRE monster in your hand",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "discard",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Lavalval Salamander" });
