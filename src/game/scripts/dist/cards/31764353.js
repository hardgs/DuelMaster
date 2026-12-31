// GENERATED from 31764353.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(31764353, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand or Deck) by sending 1 face-up \"Wynn the Wind Charmer\" and 1 face-up WIND monster you control to the GY.",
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
}, { name: "Familiar-Possessed - Wynn" });
