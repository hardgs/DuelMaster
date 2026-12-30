// GENERATED from 14258627.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14258627, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card by removing from play any 2 Rock-Type monsters in your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Gaia Plate the Earth Giant" });
