// GENERATED from 24635329.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24635329, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Shaddoll\" monster from your hand in face-up or face-down Defense Position.",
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
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            faceUp: false,
            pos: "defense",
            names: ["shaddoll"],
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
}, { name: "Qadshaddoll Keios" });
