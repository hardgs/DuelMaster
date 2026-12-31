// GENERATED from 91754175.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(91754175, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "battle_started",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if this card battles an opponent's monster, during damage calculation (in either player's turn): You can send 1 Beast, Beast-Warrior, or Winged Beast-Type monster from your hand or Deck to the Graveyard, and if you do, this card gains ATK equal to the sent monster's Level x 100, until the end of the",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
}, { name: "Caninetaur" });
