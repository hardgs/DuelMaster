// GENERATED from 73413514.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(73413514, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can Special Summon this card from your GY (if it was there when they activated) or hand (even if not), but destroy it during the End Phase.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
        kind: "monster",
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
}, { name: "Neverending Nightmare Absorber" });
