// GENERATED from 9627468.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(9627468, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If an Insect monster(s) is Special Summoned (except during the Damage Step): You can Special Summon this card from your hand.",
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
}, { name: "Humongous Hive Hegemon - Zexstagger" });
