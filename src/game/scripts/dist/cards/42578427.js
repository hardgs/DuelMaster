// GENERATED from 42578427.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(42578427, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "summoned",
    description: "If the ATK of a monster summoned by your opponent (excluding Special Summon) is 500 points or less, the monster is destroyed.",
    operation: (g) => {
    },
  });
}, { name: "Eatgaboon" });
