// GENERATED from 31887905.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(31887905, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand or Deck) by sending 1 face-up \"Aussa the Earth Charmer\" and 1 face-up EARTH monster you control to the GY.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card Special Summoned by its own effect attacks a Defense Position monster, inflict piercing battle damage.",
    props: ["piercing"],
  });
}, { name: "Familiar-Possessed - Aussa" });
