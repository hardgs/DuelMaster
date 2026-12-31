// GENERATED from 61181383.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61181383, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay 500 Life Points. Special Summon 1 \"Batteryman\" monster from your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["batteryman"],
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
}, { name: "Battery Charger" });
