// GENERATED from 89774530.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89774530, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Heroic Challenger - Double Lance\" from your hand or Graveyard in face-up Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            faceUp: true,
            pos: "defense",
            names: ["heroic challenger - double lance"],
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
}, { name: "Heroic Challenger - Double Lance" });
