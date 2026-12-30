// GENERATED from 92644052.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92644052, (c) => {
  c.ignition({
    range: ["spell"],
    description: "You can return this card to the hand",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Supreme King Dragon\" monster, \"Supreme King Gate\" monster, or \"Soul of the Supreme King\" from your Deck to your hand.",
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
            names: ["supreme king dragon"],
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
}, { name: "Performapal Duelist Extraordinaire" });
