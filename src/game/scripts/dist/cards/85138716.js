// GENERATED from 85138716.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85138716, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 2 Level 4 or lower Normal Monsters with the same name from your Deck, but destroy them during the End Phase.",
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
            levelMax: 4,
            isNormal: true,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Rescue Rabbit" });
