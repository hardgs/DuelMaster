// GENERATED from 90374791.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90374791, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send 1 Equip Spell Card from your hand to the Graveyard to activate this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            kind: "spell",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Armed Changer" });
