// GENERATED from 60946968.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60946968, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If your opponent's monster battles an \"Alien\" monster you control, the opponent's monster loses 300 ATK and DEF during damage calculation only.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: -300,
        dur: "end_turn",
      });
    },
  });
}, { name: "Otherworld - The \"A\" Zone" });
