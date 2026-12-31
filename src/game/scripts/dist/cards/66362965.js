// GENERATED from 66362965.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(66362965, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls at least 2 more monsters than you do, you can Special Summon this card (from your hand).",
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
}, { name: "The Fiend Megacyber" });
