// GENERATED from 85682655.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85682655, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    description: "After damage calculation, if this card battled an opponent's monster: You can destroy that opponent's monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Wind-Up Juggler" });
