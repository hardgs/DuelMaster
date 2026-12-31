// GENERATED from 10178757.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(10178757, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card is added from your Deck to your hand by the effect of a \"Genex\" monster, you can Special Summon this card.",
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
}, { name: "R-Genex Oracle" });
