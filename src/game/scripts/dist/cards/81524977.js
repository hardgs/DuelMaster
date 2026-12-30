// GENERATED from 81524977.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81524977, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can send this card to the Graveyard to inflict 500 damage to your opponent for each Plant Counter on it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Seed Cannon" });
