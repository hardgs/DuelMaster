// GENERATED from 13093792.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13093792, (c) => {
  c.ignition({
    range: ["monster"],
    description: "send it to the GY, otherwise place it on the bottom of your Deck.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Destiny HERO - Diamond Dude" });
