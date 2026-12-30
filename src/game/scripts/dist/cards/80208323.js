// GENERATED from 80208323.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80208323, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can Special Summon this card from your Graveyard.",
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
}, { name: "Interplanetarypurplythorny Beast" });
