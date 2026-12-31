// GENERATED from 40916023.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(40916023, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "During each of your opponent's Standby Phases, you can change the battle position of 1 of your opponent's face-up Monster Cards.",
    condition: (g) => {
      return ((g.phase === "standby") && !((g.isMyTurn != null && g.isMyTurn !== false)));
    },
    operation: (g) => {
    },
  });
}, { name: "Aqua Spirit" });
