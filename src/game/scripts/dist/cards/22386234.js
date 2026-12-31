// GENERATED from 22386234.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22386234, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When another monster is Normal Summoned to either player's side of the field, destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Aurora Paragon" });
