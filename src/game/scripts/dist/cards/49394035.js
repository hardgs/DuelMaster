// GENERATED from 49394035.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_check_cond, kit_op } from '../kit.js';

export default defineCard(49394035, (c) => {
  c.ignition({
    range: ["grave"],
    description: "Special Summon this card, but banish it when it leaves the field.",
    limit: {
      count: 1,
      per: "turn",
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
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Your opponent cannot target this card with card effects.",
  });
}, { name: "Vendread Core" });
