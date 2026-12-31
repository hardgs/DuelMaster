// GENERATED from 93882364.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93882364, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Tribute this card to Special Summon 1 \"Genex\" monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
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
}, { name: "Genex Worker" });
