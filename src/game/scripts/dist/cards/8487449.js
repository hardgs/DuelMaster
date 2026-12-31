// GENERATED from 8487449.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(8487449, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) in Attack Position.",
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
}, { name: "Jester Confit" });
