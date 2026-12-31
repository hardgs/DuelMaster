// GENERATED from 6544078.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(6544078, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand by removing from play 1 Spirit monster from your hand.",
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
}, { name: "Izanagi" });
