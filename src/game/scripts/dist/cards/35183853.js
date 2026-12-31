// GENERATED from 35183853.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(35183853, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "At the start of your Main Phase 1, if your opponent controls more monsters than you do and you control a Beast-Warrior-Type \"Bujin\" monster: Until the end of your opponent's next turn, Spell/Trap Cards, and their effects, cannot be activated.",
    condition: (g) => {
      return (((g.phase === "main1") || (("main1" === "main1") && (g.phase === "main2"))) && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Bujin Regalia - The Mirror" });
