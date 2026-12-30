// GENERATED from 97570038.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97570038, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy the monster(s) that battle with these monsters on your side of the field this turn, at the end of each Damage Step.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Kaminote Blow" });
