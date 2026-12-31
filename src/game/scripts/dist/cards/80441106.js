// GENERATED from 80441106.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(80441106, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    mandatory: true,
    description: "When this card is destroyed and sent to the Graveyard as a result of battle, select 2 cards from your opponent's Graveyard, add them to your opponent's Deck and the Deck is then shuffled.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Keldo" });
