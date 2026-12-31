// GENERATED from 75539614.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(75539614, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay LP in multiples of 100 (max. 2000); equip this card to a monster. It gains that much ATK and DEF. You can only activate 1 \"Psychic Blade\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Psychic Blade" });
