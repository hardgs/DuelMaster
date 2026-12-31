// GENERATED from 11335209.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(11335209, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control \"King's Sarcophagus\", you can Special Summon this card (from your GY).",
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
}, { name: "Duamutef, Blessing of Horus" });
