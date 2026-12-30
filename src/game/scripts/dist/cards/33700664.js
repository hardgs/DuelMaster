// GENERATED from 33700664.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33700664, (c) => {
  c.quick({
    range: ["monster"],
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
}, { name: "Trirealm Rift Vilvortex" });
