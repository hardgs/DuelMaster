// GENERATED from 26775203.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(26775203, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When your opponent declares a direct attack: You can Special Summon this card from your hand.",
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
}, { name: "Blackwing - Ghibli the Searing Wind" });
