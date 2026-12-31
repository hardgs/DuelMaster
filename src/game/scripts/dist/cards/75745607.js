// GENERATED from 75745607.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(75745607, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "If this card inflicts Battle Damage to your opponent, they discard all cards in their hand during the next Draw Phase, before they draw.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
}, { name: "Hino-Kagu-Tsuchi" });
