// GENERATED from 76500786.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(76500786, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "During damage calculation, if your Link Monster battles an opponent's monster: Your monster gains ATK equal to the total Levels/Ranks of the monsters it points to x 400, during that damage calculation only. You can only activate 1 \"Star Power!!\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Star Power!!" });
