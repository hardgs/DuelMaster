// GENERATED from 12469386.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(12469386, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "destroyed",
    description: "If a Level 5 or higher Plant-Type monster you control is destroyed, you can Special Summon this card from the Graveyard.",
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
}, { name: "Revival Rose" });
