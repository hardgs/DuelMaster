// GENERATED from 53119267.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(53119267, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "activated",
    description: "When your opponent's card(s) in their hand are discarded to the Graveyard, inflict 500 points of damage to their Life Points for each card that was discarded.",
    operation: (g) => {
    },
  });
}, { name: "Magical Thorn" });
