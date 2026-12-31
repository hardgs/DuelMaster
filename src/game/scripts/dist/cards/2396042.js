// GENERATED from 2396042.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2396042, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "At the start of the Damage Step, if this card battles a Pendulum Monster: This card's ATK and DEF become half its current ATK and DEF until the end of the Damage Step.",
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
        key: "def",
        factor: 2,
        dur: "permanent",
      });
    },
  });
}, { name: "Steel Cavalry of Dinon" });
