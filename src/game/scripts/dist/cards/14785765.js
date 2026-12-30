// GENERATED from 14785765.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(14785765, (c) => {
  c.ignition({
    range: ["grave"],
    description: "Special Summon this card",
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
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "me",
      });
    },
  });
}, { name: "Blackwing - Zephyros the Elite" });
