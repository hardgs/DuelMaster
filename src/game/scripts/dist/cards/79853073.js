// GENERATED from 79853073.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79853073, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 2000 ATK and DEF during that damage calculation only.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 2000,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Cipher Soldier" });
