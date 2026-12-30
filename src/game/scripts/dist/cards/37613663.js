// GENERATED from 37613663.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37613663, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "shuffle this card into the Deck instead of sending it to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "self",
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Millennium Ankh" });
