// GENERATED from 13945283.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(13945283, (c) => {
  c.trigger({
    event: "battle_end",
    range: ["monster"],
    mandatory: true,
    description: "If this card is attacked by a monster: return that monster to the hand after damage calculation.",
    condition: (g) => {
      let e = g.event;
      return ((e.target === g.card) && e.attacker.onField);
    },
    operation: (g) => {
      g.toHand(g.event.attacker);
    },
  });
}, { name: "Wall of Illusion" });
