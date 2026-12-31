// GENERATED from 94656263.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(94656263, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When you Normal Summon a Level 4 monster: You can Special Summon this card from your hand.",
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
}, { name: "Kagetokage" });
