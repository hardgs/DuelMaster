// GENERATED from 2148918.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(2148918, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 2,
    event: "special_summoned",
    mandatory: true,
    description: "When a monster(s) is Special Summoned to your opponent's field, if you control a \"Ninja\" monster: Halve the current ATK of that Special Summoned monster(s).",
    condition: (g) => {
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Armor Ninjitsu Art of Rust Mist" });
