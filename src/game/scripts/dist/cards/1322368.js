// GENERATED from 1322368.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1322368, (c) => {
  c.ignition({
    range: ["monster"],
    description: "take 1 \"SPYRAL\" monster from your Deck or GY, and either add it to your hand or Special Summon it to your zone this card points to.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "deck",
            who: "both",
            kind: "monster",
            names: ["spyral"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "SPYRAL Double Helix" });
