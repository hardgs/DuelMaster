// GENERATED from 71829750.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(71829750, (c) => {
  c.ignition({
    range: ["monster"],
    description: "shuffle your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "shuffle",
      });
    },
  });
}, { name: "Serpentine Princess" });
