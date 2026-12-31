// GENERATED from 22371016.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(22371016, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    mandatory: true,
    description: "When this card battles a LIGHT monster, remove that monster from play after damage calculation.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
}, { name: "Ally of Justice Unknown Crusher" });
