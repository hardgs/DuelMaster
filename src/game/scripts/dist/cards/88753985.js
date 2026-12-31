// GENERATED from 88753985.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(88753985, (c) => {
  c.ignition({
    range: ["monster"],
    description: "During the End Phase, if this card was destroyed by battle and sent to the Graveyard this turn and was face-up at the start of the Damage Step: Special Summon this card from the Graveyard.",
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
}, { name: "Fox Fire" });
