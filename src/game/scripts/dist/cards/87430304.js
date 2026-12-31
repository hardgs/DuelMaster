// GENERATED from 87430304.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(87430304, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a face-up \"Chronomaly\" monster, you can Special Summon this card (from your hand) in face-up Defense Position.",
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
}, { name: "Chronomaly Moai" });
