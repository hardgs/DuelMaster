// GENERATED from 83446909.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83446909, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 \"Batteryman\" monster, except \"Batteryman Charger\", from your hand or Deck.",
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
            names: ["batteryman"],
            exclude: "batteryman charger",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 300,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Batteryman Charger" });
