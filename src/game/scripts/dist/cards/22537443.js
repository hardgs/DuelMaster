// GENERATED from 22537443.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(22537443, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 2,
    event: "attack_declared",
    description: "If your monster inflicts battle damage to your opponent by a direct attack: Gain the same amount of LP.",
    operation: (g) => {
    },
  });
}, { name: "Sebek's Blessing" });
