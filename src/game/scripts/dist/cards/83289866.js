// GENERATED from 83289866.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83289866, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "The first time each \"Witchcrafter\" monster you control would be destroyed each turn, by battle or card effect, it is not destroyed. You can only use 1 of the following effects of \"Witchcrafter Bystreet\" per turn, and only once that turn.\n● If a \"Witchcrafter\" monster you control would discard to act",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Witchcrafter Bystreet" });
