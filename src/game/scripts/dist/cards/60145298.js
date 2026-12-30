// GENERATED from 60145298.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60145298, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Diabellze the White Witch" });
