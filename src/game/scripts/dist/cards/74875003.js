// GENERATED from 74875003.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74875003, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon up to 2 \"Ra's Disciple\" from your hand and/or Deck.",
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
            names: ["ra's disciple"],
          },
          n: {
            min: 0,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ra's Disciple" });
