// GENERATED from 67232306.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(67232306, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    description: "When a face-up monster you control is targeted for an attack: Its ATK becomes equal to that of the attacking monster.",
    operation: (g) => {
    },
  });
}, { name: "Mirror Mail" });
