// GENERATED from 23171610.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23171610, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Double the ATK of all Machine monsters you currently control, until the end of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Machine",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        factor: 2,
        dur: "end_turn",
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "During the End Phase of this turn, destroy those monsters.",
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
}, { name: "Limiter Removal" });
