// GENERATED from 50277973.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(50277973, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate this card by declaring 1 Monster Type and 1 Attribute; Special Summon this card as a Normal Monster (Level 4/ATK 1800/DEF 1000) with that Type and Attribute. (This card is also still a Trap Card.)",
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
}, { name: "Swamp Mirrorer" });
