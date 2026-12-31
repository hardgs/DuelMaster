// GENERATED from 28649820.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(28649820, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During either player's Main Phase: Special Summon this card as a Normal Monster (Reptile-Type/EARTH/Level 4/ATK 1600/DEF 1800). (This card is also still a Trap Card.)",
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
}, { name: "Embodiment of Apophis" });
