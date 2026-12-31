// GENERATED from 23571046.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(23571046, (c) => {
  c.ignition({
    range: ["grave"],
    description: "If this card is in your Graveyard: You can Special Summon this card, but banish it when it leaves the field.",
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
}, { name: "Quillbolt Hedgehog" });
