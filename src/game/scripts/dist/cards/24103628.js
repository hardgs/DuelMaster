// GENERATED from 24103628.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24103628, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"HERO\" monster with 1000 or less ATK from your Deck in face-up Defense Position.",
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
            names: ["hero"],
            atkMax: 1000,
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
}, { name: "Phantom Magician" });
