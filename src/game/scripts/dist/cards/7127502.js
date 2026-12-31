// GENERATED from 7127502.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7127502, (c) => {
  c.ignition({
    range: ["monster"],
    description: "At the start of the Damage Step, if this card battles a Pendulum Monster: Destroy both that monster and this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Lector Pendulum, the Dracoverlord" });
