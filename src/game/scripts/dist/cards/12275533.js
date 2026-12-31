// GENERATED from 12275533.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(12275533, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "if your opponent Summoned 3 or more monsters this turn: You can Special Summon this card from your hand.",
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
}, { name: "Trifortressops" });
