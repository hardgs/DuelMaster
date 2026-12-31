// GENERATED from 54773234.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(54773234, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 2,
    event: "activated",
    description: "If a monster battles an opponent's monster, during damage calculation: Negate all other card effects on the field until the end of the Damage Step, also damage calculation for this battle uses each monster's original ATK and DEF.",
    operation: (g) => {
    },
  });
}, { name: "Forbidden Scripture" });
