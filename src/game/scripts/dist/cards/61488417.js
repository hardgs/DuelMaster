// GENERATED from 61488417.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61488417, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Yang Zing\" monster from your Deck, except \"Chiwen, Light of the Yang Zing\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            attribute: "LIGHT",
            names: ["yang zing"],
            exclude: "chiwen, light of the yang zing",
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
    range: ["hand"],
    description: "You can Special Summon this card",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Chiwen, Light of the Yang Zing" });
