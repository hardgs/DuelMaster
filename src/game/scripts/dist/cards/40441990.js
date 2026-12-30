// GENERATED from 40441990.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40441990, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can return that monster to the Extra Deck.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toExtra",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "World Legacy - \"World Key\"" });
