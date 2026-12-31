// GENERATED from 43426903.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(43426903, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks a monster, after damage calculation: The ATK of that monster becomes 0, also it cannot change its battle position.",
    operation: (g) => {
    },
  });
}, { name: "Reptilianne Gorgon" });
