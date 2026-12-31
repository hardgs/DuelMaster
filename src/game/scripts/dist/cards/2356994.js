// GENERATED from 2356994.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(2356994, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "If this card inflicts Battle Damage to your opponent's Life Points, your opponent skips their next Battle Phase.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
}, { name: "Great Long Nose" });
