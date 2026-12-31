// GENERATED from 10132124.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(10132124, (c) => {
  c.ignition({
    range: ["hand", "banished"],
    description: "When a face-up Fish, Sea Serpent, or Aqua-Type monster(s) you control is banished: You can Special Summon this card from your hand or Graveyard.",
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
}, { name: "Wingtortoise" });
