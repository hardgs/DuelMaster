// GENERATED from 90135989.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90135989, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your Standby Phases, place 1 Fog Counter on every face-up monster.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Fog",
        n: 1,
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
      });
    },
  });
}, { name: "Cloudian Squall" });
