// GENERATED from 49479374.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49479374, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Add 2 Level 4 or lower \"Batteryman\" monsters from your Graveyard to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["batteryman"],
            levelMax: 4,
            exclude: "graveyard",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Quick Charger" });
