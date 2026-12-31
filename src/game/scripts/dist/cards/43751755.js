// GENERATED from 43751755.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43751755, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Tribute this card while \"Neo Space\" is on the field to Special Summon 1 \"Neo-Spacian Dark Panther\" from your hand or Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["neo-spacian dark panther"],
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
}, { name: "Chrysalis Pantail" });
