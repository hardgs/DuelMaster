// GENERATED from 60806437.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60806437, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 FIRE monster with 1500 or less ATK from your Deck, in face-up Attack Position.",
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
            attribute: "FIRE",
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
}, { name: "UFO Turtle" });
