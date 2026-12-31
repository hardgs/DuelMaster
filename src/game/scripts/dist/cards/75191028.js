// GENERATED from 75191028.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(75191028, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Gains these effects based on the number of Dinosaur monsters used as Fusion Material for this card.",
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if you excavate a card(s) by a \"GMX\" card effect: You can destroy all other monsters on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "GMX - COMPREX" });
