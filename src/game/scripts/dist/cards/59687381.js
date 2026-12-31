// GENERATED from 59687381.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(59687381, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "For each monster a player controls in their Main Monster Zone, their Spells/Traps in the same column as that monster cannot be destroyed by their opponent's card effects, and their opponent cannot target them with card effects.",
    operation: (g) => {
    },
  });
}, { name: "Defense Zone" });
