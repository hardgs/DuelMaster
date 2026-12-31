// GENERATED from 59509952.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(59509952, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "If you have exactly 4 Fairy monsters in your GY, you can Special Summon this card (from your hand).",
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
}, { name: "Archlord Kristya" });
