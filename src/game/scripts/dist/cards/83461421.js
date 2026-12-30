// GENERATED from 83461421.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83461421, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you can destroy 1 Spell/Trap your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "spelltrap",
          filter: {
            where: "spelltrap",
            who: "opponent",
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Pendulum Storm" });
