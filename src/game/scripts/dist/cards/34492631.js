// GENERATED from 34492631.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(34492631, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls a Level 5 or higher monster, you can Special Summon this card (from your hand).",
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
}, { name: "Junk Giant" });
