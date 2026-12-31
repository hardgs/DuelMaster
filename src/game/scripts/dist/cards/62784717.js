// GENERATED from 62784717.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(62784717, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 2,
    event: "phase_start",
    mandatory: true,
    description: "During your opponent's Standby Phase, toss a coin.",
    condition: (g) => {
      return ((g.phase === "standby") && !((g.isMyTurn != null && g.isMyTurn !== false)));
    },
    operation: (g) => {
    },
  });
}, { name: "Tour of Doom" });
