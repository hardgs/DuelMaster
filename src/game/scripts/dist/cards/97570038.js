// GENERATED from 97570038.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97570038, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate only if there is at least 1 face-up \"Chu-Ske the Mouse Fighter\", \"Monk Fighter\", or \"Master Monk\" on your side of the field. Destroy the monster(s) that battle with these monsters on your side of the field this turn, at the end of each Damage Step.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Kaminote Blow" });
