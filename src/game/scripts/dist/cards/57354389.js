// GENERATED from 57354389.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(57354389, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If all monsters you control are Rock-Type monsters (min. 1) while this card is in your Graveyard: You can Special Summon this card.",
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
}, { name: "Sentry Soldier of Stone" });
