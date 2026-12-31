// GENERATED from 25334372.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(25334372, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 2,
    event: "attack_declared",
    description: "If a monster you control attacks a monster whose ATK is higher than itself during damage calculation: Your battling monster gains ATK equal to the difference between your LP and your opponent's, during that damage calculation only. You can only activate 1 \"Tsukumo Slash\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Tsukumo Slash" });
