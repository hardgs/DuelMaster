// GENERATED from 20838380.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(20838380, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When a Fish, Sea Serpent, or Aqua-Type monster is Normal or Special Summoned to your side of the field: You can Special Summon this card from your hand.",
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
}, { name: "Shark Stickers" });
