// GENERATED from 87340664.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(87340664, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "When this face-up card on the field attacks or is attacked and it is destroyed as a result of battle, the player who destroyed it takes 1000 points of damage.",
    operation: (g) => {
    },
  });
}, { name: "Atomic Firefly" });
