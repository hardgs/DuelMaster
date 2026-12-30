// GENERATED from 59297550.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59297550, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 4 or lower \"Wind-Up\" monster from your Deck in face-up Defense Position.",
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
            faceUp: true,
            pos: "defense",
            attribute: "WIND",
            names: ["wind-up"],
            levelMax: 4,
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
}, { name: "Wind-Up Magician" });
