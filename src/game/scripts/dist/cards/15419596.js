// GENERATED from 15419596.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15419596, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card gains an effect based on your Main Monster Zone it is in.\n● Leftmost: Gains 1000 ATK/DEF.\n● Rightmost: Can make up to 2 attacks on monsters during each Battle Phase.\n● Center: Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effec",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Ghost Bird of Bewitchment" });
