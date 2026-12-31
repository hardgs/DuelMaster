// GENERATED from 47795344.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(47795344, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If the effect of a \"Naturia\" monster you control was activated during this turn, you can Special Summon this card from your hand.",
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
}, { name: "Naturia Hydrangea" });
