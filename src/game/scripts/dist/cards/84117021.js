// GENERATED from 84117021.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84117021, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "your opponent cannot activate cards or effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "all",
        dur: "end_turn",
      });
    },
  });
}, { name: "Spell Wall" });
