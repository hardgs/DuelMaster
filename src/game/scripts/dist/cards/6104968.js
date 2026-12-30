// GENERATED from 6104968.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6104968, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Bubonic Vermin\" from your Deck in face-down Defense Position.",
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
            names: ["bubonic vermin"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "shuffle",
      });
    },
  });
}, { name: "Bubonic Vermin" });
