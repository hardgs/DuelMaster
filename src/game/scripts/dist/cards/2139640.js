// GENERATED from 2139640.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(2139640, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "At the start of your Main Phase 1: You can reveal this card in your hand; each player gains 300 LP.",
    condition: (g) => {
      return (((g.phase === "main1") || (("main1" === "main1") && (g.phase === "main2"))) && g.isMyTurn);
    },
    cost: (g) => {
      g.reveal([g.card]);
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Amabie" });
