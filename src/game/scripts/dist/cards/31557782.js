// GENERATED from 31557782.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(31557782, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control an \"Ancient Gear\", you can Special Summon this card (from your hand) in face-up Attack Position.",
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
}, { name: "Ancient Gear" });
