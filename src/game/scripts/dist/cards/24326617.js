// GENERATED from 24326617.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(24326617, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls 2 or more cards in their Spell & Trap Zones, you can Special Summon this card (from your hand).",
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
}, { name: "Escher the Frost Vassal" });
