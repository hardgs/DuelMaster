// GENERATED from 82833574.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82833574, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon that monster from your Extra Deck, but it cannot be used as Link Material.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ars Magna Academic Arcane Apparition Acropolis" });
