// GENERATED from 41570943.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41570943, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon up to 3 monsters that mention \"Atlantis, City of the Sea Dragon\" from your GY to your zone this card points to, also you cannot Special Summon for the rest of this turn.",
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
            names: ["atlantis, city of the sea dragon"],
          },
          n: {
            min: 0,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Azure Ocean Dragon Lord - Neo-Daedalus Rage" });
