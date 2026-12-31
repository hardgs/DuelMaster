// GENERATED from 46089249.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46089249, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand to select 1 face-up monster on the field. Destroy that monster, and both players take 1000 damage.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      g.damage(g.player, 1000);
      g.damage(g.opponent, 1000);
    },
  });
}, { name: "Koa'ki Ring" });
