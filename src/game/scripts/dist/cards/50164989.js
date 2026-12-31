// GENERATED from 50164989.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(50164989, (c) => {
  c.ignition({
    range: ["grave"],
    description: "When a Plant-Type Tuner monster is Normal Summoned to your side of the field: You can Special Summon this card from your Graveyard in Attack Position.",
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
}, { name: "Dark Verger" });
