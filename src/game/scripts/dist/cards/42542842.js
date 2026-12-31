// GENERATED from 42542842.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(42542842, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When a \"Mayakashi\" monster(s) is Special Summoned to your field from the Extra Deck, while this card is in the GY (except during the Damage Step): You can Special Summon this card.",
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
}, { name: "Dakki, the Graceful Mayakashi" });
