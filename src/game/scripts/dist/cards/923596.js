// GENERATED from 923596.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(923596, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can change this card to face-down Defense Position.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
        },
        pos: "facedown",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Geargia\" monster from your Deck to your hand, except \"Geargiarmor\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["geargia"],
            exclude: "geargiarmor",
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
}, { name: "Geargiarmor" });
