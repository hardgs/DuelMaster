// GENERATED from 15839054.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15839054, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can add 1 Spell Card from your Deck to your hand with \"Polymerization\" or \"Fusion\" in the card name, except \"Diffusion Wave-Motion\".",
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
            names: ["polymerization"],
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
}, { name: "Synchro Fusionist" });
