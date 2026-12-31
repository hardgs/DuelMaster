// GENERATED from 42364374.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42364374, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If you control no other Insect-Type monsters, this card's ATK and DEF become 1000.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "def",
        value: 1000,
      });
    },
  });
}, { name: "Arsenal Bug" });
