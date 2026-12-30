// GENERATED from 48150362.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48150362, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can Special Summon this card from your GY, but banish it when it leaves the field.",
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
}, { name: "Destiny HERO - Drawhand" });
