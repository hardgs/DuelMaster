// GENERATED from 51402177.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(51402177, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can pay 500 Life Points to Special Summon this card when \"Pyramid of Light\" is on the field.",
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
}, { name: "Sphinx Teleia" });
