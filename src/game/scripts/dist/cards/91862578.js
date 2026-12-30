// GENERATED from 91862578.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91862578, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 400 ATK and DEF for each card in your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 400,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Enraged Muka Muka" });
