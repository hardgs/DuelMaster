// GENERATED from 7264861.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(7264861, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks while you have no cards in your hand, your opponent cannot activate any Spell or Trap Cards until after the Damage Step.",
    operation: (g) => {
    },
  });
}, { name: "Infernity Beast" });
