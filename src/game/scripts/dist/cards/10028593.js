// GENERATED from 10028593.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10028593, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "left_field",
    description: "If this face-up card leaves the field: Special Summon 1 \"Reborn Tengu\" from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["reborn tengu"],
            kind: "monster",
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
}, { name: "Reborn Tengu" });
