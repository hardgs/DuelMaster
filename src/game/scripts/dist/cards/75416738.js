// GENERATED from 75416738.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(75416738, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by the effects of \"Hole\" Normal Traps.",
    props: ["indestructible_effect"],
  });
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase, if you control a \"Traptrix\" monster (Quick Effect): You can Special Summon this card from your hand, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Insect or Plant monsters.",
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
}, { name: "Traptrix Arachnocampa" });
