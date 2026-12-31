// GENERATED from 98437424.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(98437424, (c) => {
  c.trigger({
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "normal_summoned",
    description: "When your opponent Normal Summons or Sets a monster, you can Special Summon this card from your hand.",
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
}, { name: "Naturia Cosmobeet" });
