// GENERATED from 32391566.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(32391566, (c) => {
  c.trigger({
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "special_summoned",
    description: "When your opponent Special Summons a monster(s), except during the Damage Step: You can Special Summon this card from your hand, and if you do, your opponent takes any effect damage you would have taken from their card effects this turn, instead.",
    condition: (g) => {
      return ((g.event.player !== g.player) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Extra Veiler" });
