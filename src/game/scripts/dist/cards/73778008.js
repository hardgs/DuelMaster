// GENERATED from 73778008.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73778008, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 500 ATK and DEF for each Fish, Sea Serpent, or Aqua-Type monster in your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 500,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Rage of the Deep Sea" });
