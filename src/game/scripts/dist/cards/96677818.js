// GENERATED from 96677818.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96677818, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "return them to the top of the Deck in any order.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
        },
        pos: "top",
      });
    },
  });
}, { name: "Spellbook Organization" });
