// GENERATED from 90303176.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(90303176, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a WATER monster, you can Special Summon this card (from your hand), but you cannot Special Summon monsters from your hand for the rest of this turn.",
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
}, { name: "Silent Angler" });
