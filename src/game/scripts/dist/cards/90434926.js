// GENERATED from 90434926.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90434926, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "During your Draw Phase, if you draw a DARK monster(s): You can reveal any number of them; send them to the GY, then you can draw 1 more card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Veil of Darkness" });
