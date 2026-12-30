// GENERATED from 47921178.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(47921178, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand",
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
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Battlin' Boxer Chief Second" });
