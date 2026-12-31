// GENERATED from 98535702.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98535702, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When you take damage by battle or by a card effect: Gain Life Points equal to the damage you took.",
    operation: async (g) => {
      await kit_op(g, {
        op: "healPer",
        who: "me",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "Damage Vaccine Omega MAX" });
