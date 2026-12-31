// GENERATED from 18752707.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(18752707, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "If your opponent controls a monster(s) and you control as many or fewer monsters: Monsters currently on the field gain ATK equal to the combined Levels of all monsters their controller currently controls x 100, until the end of this turn.",
    operation: (g) => {
    },
  });
}, { name: "Magical Star Illusion" });
