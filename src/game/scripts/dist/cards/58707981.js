// GENERATED from 58707981.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(58707981, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If there is a column with no cards, you can Special Summon this card (from your hand) to your zone in that column.",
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
}, { name: "Disablaster the Negation Fortress" });
