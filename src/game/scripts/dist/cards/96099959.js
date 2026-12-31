// GENERATED from 96099959.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(96099959, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When another \"Saber\" monster you control is destroyed by battle and sent to the Graveyard, you can pay 500 Life Points to Special Summon this card from the Graveyard.",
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
}, { name: "X-Saber Palomuro" });
