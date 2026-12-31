// GENERATED from 37053871.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(37053871, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    description: "If your opponent's monster attacks a monster you control: You can make the attack a direct attack instead.",
    operation: (g) => {
    },
  });
}, { name: "Astral Barrier" });
