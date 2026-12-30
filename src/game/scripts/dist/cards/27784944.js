// GENERATED from 27784944.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27784944, (c) => {
  c.ignition({
    range: ["banished"],
    description: "You can Special Summon this banished card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "The Weather Painter Aurora" });
