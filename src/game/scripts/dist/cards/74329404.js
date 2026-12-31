// GENERATED from 74329404.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(74329404, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time a face-up \"Destiny HERO\" monster(s) you control is destroyed, place 1 D Counter on this card for each of those monsters. When you Normal or Special Summon a monster during your Main Phase: You can send this card with 2 or more D Counters to the Graveyard; add up to 2 cards from your Deck a",
    condition: (g) => {
      return ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "D - Formation" });
