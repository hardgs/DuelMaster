// GENERATED from 36834155.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36834155, (c) => {
  c.ignition({
    range: ["monster"],
    description: "this card gains 1000 ATK until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 1000,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Photon Pirate" });
