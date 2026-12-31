// GENERATED from 67675300.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(67675300, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by removing 4 Ice Counters from anywhere on the field.",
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
}, { name: "Snowdust Dragon" });
