// GENERATED from 82361206.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(82361206, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "When the equipped monster inflicts Battle Damage to your opponent, you can select up to 2 monsters in your opponent's Graveyard, and remove them from play.",
    operation: (g) => {
    },
  });
}, { name: "Tokkosho of Ghost Destroying" });
