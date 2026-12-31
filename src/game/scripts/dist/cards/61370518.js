// GENERATED from 61370518.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61370518, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your Standby Phases, you must pay 500 Life Points (this is not optional), or this card is destroyed.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Before resolving an opponent's card effect that targets this card, roll a six-sided die, negate the effect if you roll 1, 3, or 6, and if you do, destroy that card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Skull Archfiend of Lightning" });
