// GENERATED from 6930746.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(6930746, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls a monster with 2000 or more ATK, you can Special Summon this card (from your hand).",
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
}, { name: "Schwarzschild Limit Dragon" });
