// GENERATED from 20457551.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(20457551, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you can send this card to the Graveyard instead.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "destroyed",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Iron Core Armor" });
