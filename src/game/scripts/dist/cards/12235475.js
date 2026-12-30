// GENERATED from 12235475.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12235475, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can send 1 card from your hand to the GY;",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 600,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Fabled Ashenveil" });
