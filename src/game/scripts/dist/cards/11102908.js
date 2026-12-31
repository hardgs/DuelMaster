// GENERATED from 11102908.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11102908, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When a \"Six Samurai\" monster is attacked, the attacking monster loses 500 ATK during damage calculation only.",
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
        atk: -500,
        dur: "end_turn",
      });
    },
  });
}, { name: "Shien's Castle of Mist" });
