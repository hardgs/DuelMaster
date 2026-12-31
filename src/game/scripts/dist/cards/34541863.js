// GENERATED from 34541863.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34541863, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your Standby Phases, put 1 A-Counter on 1 face-up monster your opponent controls.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "A",
        n: 1,
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "\"A\" Cell Breeding Device" });
