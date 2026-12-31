// GENERATED from 3078576.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(3078576, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "When this card inflicts Battle Damage to your opponent, they skip their next Draw Phase.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
}, { name: "Yata-Garasu" });
