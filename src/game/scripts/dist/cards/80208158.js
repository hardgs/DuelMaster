// GENERATED from 80208158.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(80208158, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "attack_declared",
    description: "When an opponent's monster declares a direct attack while this card is in your Graveyard: You can Special Summon this card from your Graveyard in face-up Defense Position.",
    condition: (g) => {
      return (((g.attack != null) && (g.attack.player !== g.player)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "D.D. Esper Star Sparrow" });
