// GENERATED from 49460512.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(49460512, (c) => {
  c.trigger({
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "destroyed",
    description: "When a face-up \"Blackwing\" monster you control is destroyed by a card effect and sent to the Graveyard (except during the Damage Step): You can Special Summon this card from your hand.",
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
}, { name: "Blackwing - Kogarashi the Wanderer" });
