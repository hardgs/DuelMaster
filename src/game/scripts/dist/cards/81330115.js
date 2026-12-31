// GENERATED from 81330115.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(81330115, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During your Standby Phase: Detach 1 Xyz Material from this card or take 2000 damage.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Number 30: Acid Golem of Destruction" });
