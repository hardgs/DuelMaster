// GENERATED from 92512625.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92512625, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "If this is the only Set card in your Spell & Trap Zone, when a monster(s) would be Summoned, OR a Spell/Trap Card, or monster effect is activated: Pay 3000 LP; negate the Summon or activation, and if you do, destroy that card.",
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
    },
  });
}, { name: "Solemn Scolding" });
