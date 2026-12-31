// GENERATED from 16366810.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16366810, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card on the field is destroyed: The controller targets 1 monster in their Graveyard; shuffle that target into the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Yellow Duston" });
