// GENERATED from 68786330.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(68786330, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "attack_declared",
    description: "If a monster you control attacks a Defense Position monster, change that monster to face-up Attack Position at the end of the Damage Step if your attacking monster is Reptile-Type.",
    operation: (g) => {
    },
  });
}, { name: "Attack Pheromones" });
