// GENERATED from 12735388.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(12735388, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "phase_start",
    description: "If the equipped monster battles an opponent's monster, while that monster is on the field its effect(s) is negated during the Battle Phase only.",
    operation: (g) => {
    },
  });
}, { name: "Rainbow Veil" });
