// GENERATED from 54656950.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(54656950, (c) => {
  c.quick({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control \"Junk Warrior\" or a monster that mentions it, except \"Anchorbolt Hedgehog\", and this card is in your GY (Quick Effect): You can Special Summon this card in Defense Position, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Synchro Monsters.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "defense",
        });
      }
    },
  });
}, { name: "Anchorbolt Hedgehog" });
