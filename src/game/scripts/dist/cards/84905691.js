// GENERATED from 84905691.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84905691, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "special_summoned",
    description: "When your opponent Special Summons a monster, you can Tribute 1 face-up \"Naturia\" monster you control, except this card, to destroy the Special Summoned monster.",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["naturia"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Naturia Horneedle" });
