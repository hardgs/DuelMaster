// GENERATED from 45710945.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(45710945, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "If a Dragon Xyz Monster is on the field (Quick Effect): You can Special Summon this card from your hand to either field.",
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
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    mandatory: true,
    description: "If this card is Normal or Special Summoned: The owner of this card adds 1 \"Tachyon\" Spell/Trap from their Deck to their hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Galaxy-Eyes Tachyon Primal" });
