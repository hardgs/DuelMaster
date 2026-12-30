// GENERATED from 3846170.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3846170, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 Level 4 or lower \"Karakuri\" monster from your Deck in face-up Attack Position.",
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
            pos: "attack",
            names: ["karakuri"],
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
}, { name: "Karakuri Soldier mdl 236 \"Nisamu\"" });
