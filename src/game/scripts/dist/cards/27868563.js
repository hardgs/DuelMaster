// GENERATED from 27868563.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(27868563, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "Once per Chain, during the Main Phase, if this card is in your hand or GY (Quick Effect): You can detach 1 Xyz Material from a monster on either field, and if you do, Special Summon this card, also you cannot Special Summon \"Goblin Biker Boom Mach\" until the end of the next turn.",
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
}, { name: "Goblin Biker Boom Mach" });
