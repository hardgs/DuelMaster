// GENERATED from 57482479.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(57482479, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    mandatory: true,
    description: "If this card battles a DARK monster, increase the ATK of this card by 500 points during the Damage Step only.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
}, { name: "Luminous Soldier" });
