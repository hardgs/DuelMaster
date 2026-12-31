// GENERATED from 30227494.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(30227494, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control a Level 3 monster other than \"Psychic Tracker\", you can Special Summon this card (from your hand) in Defense Position.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "defense",
        });
      }
    },
  });
}, { name: "Psychic Tracker" });
