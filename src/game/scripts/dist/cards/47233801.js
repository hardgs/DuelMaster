// GENERATED from 47233801.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(47233801, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your Standby Phases: Inflict damage to both players. This damage begins at 200 and is doubled during each of your following Standby Phases.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Dark Snake Syndrome" });
