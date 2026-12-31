// GENERATED from 32062913.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32062913, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Remove 10 Spell Counters on your side of the field. Destroy all cards on your opponent's side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Mega Ton Magical Cannon" });
