// GENERATED from 10928224.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(10928224, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If an \"Amazoness\" monster is Normal or Special Summoned to your field while this card is in your hand or GY: You can Special Summon this card.",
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
}, { name: "Amazoness Baby Tiger" });
