// GENERATED from 34475451.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(34475451, (c) => {
  c.trigger({
    range: ["hand"],
    speed: 1,
    event: "attack_declared",
    description: "When an opponent's monster declares an attack: You can Special Summon this card from your hand, and if you do, change the attack target to this card and proceed to damage calculation.",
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
}, { name: "Construction Train Signal Red" });
