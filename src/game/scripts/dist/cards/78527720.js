// GENERATED from 78527720.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(78527720, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Pumpkin Carriage\" from your hand or Deck, then, if \"Golden Castle of Stromberg\" is in a Field Zone",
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
            names: ["pumpkin carriage"],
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
}, { name: "Prinzessin" });
