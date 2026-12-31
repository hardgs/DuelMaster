// GENERATED from 7025445.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(7025445, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by sending 1 Level 4 or lower monster from your hand to the Graveyard.",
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
}, { name: "Power Giant" });
