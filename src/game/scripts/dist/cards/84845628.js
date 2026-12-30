// GENERATED from 84845628.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84845628, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 100 ATK and DEF for each Tuner monster in your Graveyard.",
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
}, { name: "Bird of Paradise Lost" });
