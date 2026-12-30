// GENERATED from 71100270.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(71100270, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "grave",
      });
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
}, { name: "Goblin's Crazy Beast" });
