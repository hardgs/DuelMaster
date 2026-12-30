// GENERATED from 33822112.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33822112, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "and if you do, draw 2 cards.",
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
    },
  });
}, { name: "Trirealm Rift Savage Storms" });
