// GENERATED from 45311864.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45311864, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inflict 500 points of damage to your opponent's Life Points and increase your Life Points by 500 points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
      await kit_op(g, {
        op: "healPer",
        who: "me",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "Goblin Thief" });
