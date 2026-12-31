// GENERATED from 39439590.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(39439590, (c) => {
  c.trigger({
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "special_summoned",
    description: "When your opponent Special Summons a monster from their hand (except during the Damage Step): You can Special Summon this card from your hand.",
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
}, { name: "Cyber Dinosaur" });
