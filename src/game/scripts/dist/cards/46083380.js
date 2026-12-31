// GENERATED from 46083380.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(46083380, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "attack_declared",
    description: "If your opponent controls 3 or more monsters, they cannot declare an attack.",
    operation: (g) => {
    },
  });
}, { name: "Attraffic Control" });
