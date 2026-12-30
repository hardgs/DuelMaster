// GENERATED from 81218874.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(81218874, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Pay 500 Life Points to target 1 Level 4 or lower \"Steelswarm\" monster in your Graveyard;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 500,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Infestation Ripples" });
