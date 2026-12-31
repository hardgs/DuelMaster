// GENERATED from 32750341.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(32750341, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a \"Battlin' Boxer\" monster, you can Special Summon this card (from your hand).",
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
}, { name: "Battlin' Boxer Sparrer" });
