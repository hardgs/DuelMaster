// GENERATED from 76862289.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(76862289, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "When this card inflicts Battle Damage to your opponent, draw cards until you have 5 cards in your hand.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
}, { name: "Yamata Dragon" });
