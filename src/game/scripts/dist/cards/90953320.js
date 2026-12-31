// GENERATED from 90953320.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90953320, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If a monster is Synchro Summoned: Draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "T.G. Hyper Librarian" });
