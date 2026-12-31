// GENERATED from 28120197.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(28120197, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "If a Rock-Type monster in Defense Position is attacked, double any Battle Damage to the controller of the attacking monster.",
    operation: (g) => {
    },
  });
}, { name: "Canyon" });
