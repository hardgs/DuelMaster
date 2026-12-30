// GENERATED from 30539496.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30539496, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 non-EARTH Wyrm monster from your GY.",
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
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            race: "Wyrm",
            attribute: "EARTH",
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
}, { name: "True King Lithosagym, the Disaster" });
