// GENERATED from 43586926.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(43586926, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the End Phase, if this card is in the GY because it was destroyed on the field and sent there this turn: You can Special Summon this card, but its ATK/DEF become 1000.",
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
}, { name: "Twin-Headed Behemoth" });
