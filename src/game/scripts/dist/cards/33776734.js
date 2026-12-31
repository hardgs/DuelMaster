// GENERATED from 33776734.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(33776734, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "Activate only as Chain Link 3 or higher (Quick Effect): You can Special Summon this card from your hand.",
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
}, { name: "Winged Kuriboh LV9" });
