// GENERATED from 4848423.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(4848423, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If a player would take damage from a battle involving this card, they gain that much LP, instead.",
    operation: (g) => {
    },
  });
}, { name: "Muscle Medic" });
