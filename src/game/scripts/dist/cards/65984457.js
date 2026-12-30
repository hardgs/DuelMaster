// GENERATED from 65984457.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65984457, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can return it to the Deck to draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Gladiator Beast Torax" });
