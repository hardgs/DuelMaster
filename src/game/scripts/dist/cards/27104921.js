// GENERATED from 27104921.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27104921, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 1 Level 4 or lower monster from your GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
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
  c.ignition({
    range: ["monster"],
    description: "Send this card to the GY, and if you do, Special Summon 1 Link-4 monster from your Extra Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Forge a New Future" });
