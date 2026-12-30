// GENERATED from 70147689.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70147689, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Your opponent cannot activate cards or effects in response to the activation of \"Ancient Gear\" cards and effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "all",
        dur: "end_turn",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can Special Summon 1 \"Ancient Gear\" monster from your hand or Graveyard, also you cannot Special Summon monsters for the rest of this turn, except \"Ancient Gear\" monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["ancient gear"],
            exclude: "ancient gear",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ancient Gear Fortress" });
