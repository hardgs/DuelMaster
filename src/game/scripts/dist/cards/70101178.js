// GENERATED from 70101178.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(70101178, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control \"Eagle Shark\", you can Special Summon this card (from your hand).",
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
}, { name: "Panther Shark" });
