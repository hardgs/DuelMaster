// GENERATED from 94381039.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(94381039, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can send the top 4 cards of your Deck to the GY",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 4,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "destroy those targets.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 0,
          max: 2,
        },
        where: "field",
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
          kind: "any",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Celestia, Lightsworn Angel" });
