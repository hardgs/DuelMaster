// GENERATED from 89222931.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89222931, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 100 ATK and DEF for each Machine-Type monster on the field, except this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 100,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Machine King Prototype" });
