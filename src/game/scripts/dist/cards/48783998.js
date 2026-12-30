// GENERATED from 48783998.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48783998, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 LIGHT Fairy monster with 1500 or less ATK from your Deck.",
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
            race: "Fairy",
            attribute: "LIGHT",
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
}, { name: "Nova Summoner" });
