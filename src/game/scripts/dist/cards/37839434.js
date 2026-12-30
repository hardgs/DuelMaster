// GENERATED from 37839434.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(37839434, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon this card as a Normal Monster (Aqua/Tuner/WATER/Level 1/ATK 0/DEF 0) (this card is NOT treated as a Trap), then immediately after this effect resolves",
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
  c.quick({
    range: ["spell"],
    speed: 2,
    description: "Negate that effect.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
        kind: "spell",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
}, { name: "Ashtra's Domain" });
