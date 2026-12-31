// GENERATED from 54927180.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(54927180, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Each player shuffles their Deck and excavates the top card of their Deck. Add the excavated card with the higher ATK to that player's hand, also send the card with the lower ATK to that player's GY (Spells/Traps, and monsters with ? ATK, are treated as 0). If tied, place those cards on the bottoms o",
    operation: (g) => {
    },
  });
}, { name: "Fukubiki" });
