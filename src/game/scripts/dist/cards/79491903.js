// GENERATED from 79491903.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(79491903, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During your End Phase, change this face-up Defense Position card on the field to face-up Attack Position.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Reptilianne Naga" });
