// GENERATED from 87102774.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(87102774, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "During your Standby Phase: You can reveal this card in your hand, and it will remain revealed until the end of this turn; gain 500 LP.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    cost: (g) => {
      g.reveal([g.card]);
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Golden Ladybug" });
