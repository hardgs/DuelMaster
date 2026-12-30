// GENERATED from 19980975.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19980975, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy it and then draw 1 card for every 4 Fog Counters that were on it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Diamond-Dust Cyclone" });
