// GENERATED from 31245780.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(31245780, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only during your opponent's Standby Phase. All face-up monsters your opponent controls are changed to Attack Position, and cannot change their battle positions this turn. All monsters your opponent currently controls must attack this turn, if able.",
    operation: (g) => {
    },
  });
}, { name: "Battle Mania" });
