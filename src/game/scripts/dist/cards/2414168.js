// GENERATED from 2414168.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(2414168, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When you take battle damage: You can Special Summon this card from your hand, and if you do, it gains ATK equal to the damage you took.",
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
}, { name: "Interrupt Resistor" });
