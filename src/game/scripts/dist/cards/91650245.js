// GENERATED from 91650245.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91650245, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Place 1 card from your hand on either the top or bottom of the Deck, and if you do, Special Summon 1 \"Sylvan\" monster from your hand or Graveyard. It is unaffected by other card effects this turn. Place it on either the top or bottom of the Deck during the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            names: ["sylvan"],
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
}, { name: "Sylvan Blessing" });
