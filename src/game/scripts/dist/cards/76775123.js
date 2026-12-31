// GENERATED from 76775123.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(76775123, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "During your Standby Phase, you can look at 1 face-down card that's been Set by your opponent as long as this card remains face-up on the field.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Patrol Robo" });
