// GENERATED from 81354330.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81354330, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Warrior-Type monster with 1500 or less ATK from your Deck in Attack Position.",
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
            pos: "attack",
            race: "Warrior",
            atkMax: 1500,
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
}, { name: "Red Sparrow Summoner" });
