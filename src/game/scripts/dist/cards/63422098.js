// GENERATED from 63422098.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63422098, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 200 ATK and DEF for each non-Tuner Synchro Material Monster used to Synchro Summon this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 200,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Giganticastle" });
