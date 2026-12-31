// GENERATED from 16111820.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(16111820, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When a Defense Position \"Jurrac\" monster you control, except \"Jurrac Herra\", is destroyed by battle and sent to the GY: You can Special Summon this card from your hand or GY.",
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
}, { name: "Jurrac Herra" });
