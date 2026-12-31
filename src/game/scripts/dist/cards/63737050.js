// GENERATED from 63737050.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(63737050, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "special_summoned",
    mandatory: true,
    description: "If your opponent Special Summons a monster(s): Your opponent sends 1 card from their Extra Deck to the Graveyard.",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
    operation: (g) => {
    },
  });
}, { name: "Ryu Okami" });
