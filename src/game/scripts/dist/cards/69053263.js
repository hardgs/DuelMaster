// GENERATED from 69053263.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(69053263, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inflict 100 damage to your opponent for each Plant monster in your GY and banishment, then if this card was destroyed by the effect of \"Black Rose Dragon\"",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "chain",
        }, {
          t: "event",
          event: ["destroyed", "battle_destroyed"],
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 100,
        who: "opponent",
      });
      await kit_op(g, {
        op: "damage",
        n: 2400,
        who: "opponent",
      });
    },
  });
}, { name: "Black Rose Garden" });
