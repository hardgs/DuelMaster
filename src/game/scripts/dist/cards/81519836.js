// GENERATED from 81519836.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81519836, (c) => {
  c.ignition({
    range: ["monster"],
    description: "also add 1 EARTH Fairy monster from your Deck to your hand, except \"Vernusylph of the Misting Seedlings\", then you can Special Summon 1 EARTH monster from your GY.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            race: "Fairy",
            attribute: "EARTH",
            names: ["vernusylph of the misting seedlings"],
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Vernusylph of the Misting Seedlings" });
