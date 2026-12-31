// GENERATED from 2932235.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(2932235, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If an Xyz Monster(s) is Special Summoned, while this card is in your GY (except during the Damage Step): You can Special Summon this card, also you take no effect damage from your card effects this turn.",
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
}, { name: "Thousand Umbral Horror" });
