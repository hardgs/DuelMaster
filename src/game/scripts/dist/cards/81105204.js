// GENERATED from 81105204.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(81105204, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control a \"Blackwing\" monster other than \"Blackwing - Kris the Crack of Dawn\", you can Special Summon this card (from your hand).",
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
}, { name: "Blackwing - Kris the Crack of Dawn" });
