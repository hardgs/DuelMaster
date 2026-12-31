// GENERATED from 3701074.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3701074, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "summoned",
    mandatory: true,
    description: "When your opponent Summons a monster(s), they gain Life Points equal to half the ATK of 1 of the Summoned monsters of your choice.",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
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
}, { name: "Dark Cure" });
