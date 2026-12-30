// GENERATED from 85541675.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85541675, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can send this card from the field to the Graveyard to draw 1 card for each Karakuri Counter on this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Karakuri Anatomy" });
