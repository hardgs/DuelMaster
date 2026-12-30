// GENERATED from 45483489.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(45483489, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can send the top 2 cards of your Deck to the GY",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 2,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "add it to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          attribute: "WATER",
          names: ["deep sea sentry"],
          exclude: "deep sea sentry",
          levelMax: 4,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Deep Sea Sentry" });
