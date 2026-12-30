// GENERATED from 16605586.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16605586, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can Special Summon this card from your GY.",
    limit: {
      count: 1,
      per: "duel",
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
}, { name: "Destiny HERO - Denier" });
