// GENERATED from 44682448.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(44682448, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by paying 2000 Life Points.",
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
}, { name: "Garbage Lord" });
