// GENERATED from 74730899.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(74730899, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control 2 or more face-up \"Batteryman\" monsters, you can Special Summon this card from your hand.",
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
}, { name: "Batteryman Fuel Cell" });
