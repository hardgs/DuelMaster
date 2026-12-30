// GENERATED from 13522325.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13522325, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 300 ATK during your Battle Phase only.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 300,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Spirit of Flames" });
