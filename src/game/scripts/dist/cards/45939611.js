// GENERATED from 45939611.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45939611, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can send 1 card from your hand to the Graveyard;",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Little Fairy" });
