// GENERATED from 27699122.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(27699122, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 2,
    event: "activated",
    description: "If you control \"Toon World\": Reveal 3 Toon monsters with different names from your Deck, your opponent randomly picks 1 for you to Special Summon, ignoring its Summoning conditions, also shuffle the rest into your Deck. You can only activate 1 \"Toon Page-Flip\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Toon Page-Flip" });
