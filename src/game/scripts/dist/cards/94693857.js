// GENERATED from 94693857.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(94693857, (c) => {
  c.ignition({
    range: ["grave"],
    description: "If 2 or more Machine monsters are Special Summoned at the same time, while this card is in your GY (except during the Damage Step): You can Special Summon this card.",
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
}, { name: "Deskbot 001" });
