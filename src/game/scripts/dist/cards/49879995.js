// GENERATED from 49879995.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(49879995, (c) => {
  c.trigger({
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "special_summoned",
    description: "When your opponent Special Summons a monster (except during the Damage Step): You can Special Summon this card from your hand. 2 of your Monster Card Zones cannot be used.",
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
}, { name: "Phantom Dragon" });
