// GENERATED from 62325062.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62325062, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "summoned",
    mandatory: true,
    description: "When your opponent Summons a monster(s): Halve that monster(s)'s original ATK.",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        factor: 0.5,
        dur: "permanent",
      });
    },
  });
}, { name: "Adhesion Trap Hole" });
