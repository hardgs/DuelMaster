// GENERATED from 57499304.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57499304, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Banish that monster you control (also banish its materials).",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Reincarnation of the Seventh Emperors" });
