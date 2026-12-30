// GENERATED from 50687050.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50687050, (c) => {
  c.ignition({
    range: ["spell"],
    description: "Special Summon this card to your Main Monster Zone in its same column.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
}, { name: "Arktos XII - Chronochasm Vaylantz" });
