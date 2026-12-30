// GENERATED from 66701162.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66701162, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 7 or lower Illusion monster from your Deck, except \"Nightmare Twinkle\", but return it to the hand during the End Phase.",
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
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            race: "Illusion",
            names: ["nightmare twinkle"],
            exclude: "nightmare twinkle",
            levelMax: 7,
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
}, { name: "Nightmare Twinkle" });
