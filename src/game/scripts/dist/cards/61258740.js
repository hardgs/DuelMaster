// GENERATED from 61258740.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61258740, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send this card to the Graveyard during your opponent's 3rd End Phase after activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Sea Lord's Amulet" });
