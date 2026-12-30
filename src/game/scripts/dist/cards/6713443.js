// GENERATED from 6713443.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6713443, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon as many \"Fire Fist\" monsters as possible from your Graveyard",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            attribute: "FIRE",
            names: ["fire fist"],
          },
          n: {
            min: 1,
            max: 99,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ultimate Fire Formation - Seito" });
