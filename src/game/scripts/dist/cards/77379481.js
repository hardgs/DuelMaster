// GENERATED from 77379481.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(77379481, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "When this card inflicts Battle Damage to your opponent's Life Points, your opponent draws cards until his/her hand has 7 cards.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
}, { name: "Sasuke Samurai #3" });
