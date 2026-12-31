// GENERATED from 20920083.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20920083, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If this card would be destroyed by card effect, you can destroy 1 card in your Spell & Trap Zone instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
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
}, { name: "Scrum Force" });
