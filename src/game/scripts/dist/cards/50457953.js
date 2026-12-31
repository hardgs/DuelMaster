// GENERATED from 50457953.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(50457953, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can target 1 WATER Dragon-Type monster you control; this card's Level becomes the current Level of that monster.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          race: "Dragon",
          attribute: "WATER",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Mythic Tree Dragon" });
