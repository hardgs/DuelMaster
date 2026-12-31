// GENERATED from 75917088.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(75917088, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During your Standby Phase, gain 800 Life Points for each monster you control.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 800,
        who: "me",
      });
    },
  });
}, { name: "Princess Pikeru" });
