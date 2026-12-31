// GENERATED from 56094445.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(56094445, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step.",
    operation: (g) => {
    },
  });
}, { name: "Ancient Gear Soldier" });
