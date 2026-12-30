// GENERATED from 10110717.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10110717, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 \"Mecha Bunny\" from your Deck in face-down Defense Position.",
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
            faceUp: false,
            pos: "defense",
            names: ["mecha bunny"],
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
}, { name: "Mecha Bunny" });
