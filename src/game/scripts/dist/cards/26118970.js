// GENERATED from 26118970.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26118970, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Rose Dragon\" monster from your hand or Deck, except \"Red Rose Dragon\", then, if it was sent for the Synchro Summon of \"Black Rose Dragon\" or a Plant Synchro Monster",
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
            race: "Plant",
            names: ["rose dragon"],
            exclude: "red rose dragon",
            isSynchro: true,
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
    description: "you can also add 1 \"Frozen Rose\" or 1 \"Blooming of the Darkest Rose\" from your Deck to your hand.",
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
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["frozen rose"],
            exclude: "deck",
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
}, { name: "Red Rose Dragon" });
