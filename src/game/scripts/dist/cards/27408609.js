// GENERATED from 27408609.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27408609, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 300 ATK and DEF for each of your banished cards.",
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
}, { name: "Golden Homunculus" });
