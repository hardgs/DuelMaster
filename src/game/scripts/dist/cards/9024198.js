// GENERATED from 9024198.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9024198, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"D/D\" monster from your Extra Deck or GY in Defense Position.",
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
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            pos: "defense",
            names: ["d/d"],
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
}, { name: "D/D/D Abyss King Gilgamesh" });
