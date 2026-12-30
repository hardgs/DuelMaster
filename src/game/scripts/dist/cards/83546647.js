// GENERATED from 83546647.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83546647, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon it from your hand, and 1 monster with the same name from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Wolf in Sheep's Clothing" });
