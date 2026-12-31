// GENERATED from 64382839.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(64382839, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Tribute 1 \"Eva Token\" to Special Summon this card from your hand.",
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
}, { name: "Zeta Reticulant" });
