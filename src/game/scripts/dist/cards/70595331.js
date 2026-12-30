// GENERATED from 70595331.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70595331, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Zombie monster from your hand or either GY, but if this card leaves the field",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "both",
          where: "hand",
          filter: {
            where: "hand",
            who: "both",
            kind: "monster",
            race: "Zombie",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Il Blud" });
