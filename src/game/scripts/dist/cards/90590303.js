// GENERATED from 90590303.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90590303, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Standby Phase, detach 1 material from this card.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If you cannot, destroy it.",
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
  c.ignition({
    range: ["monster"],
    description: "While this card is in face-up Defense Position, change all face-up monsters on the field to Defense Position, also negate the activated effects of monsters that were in Defense Position when that effect was activated.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Number 41: Bagooska the Terribly Tired Tapir" });
