// GENERATED from 49785720.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(49785720, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a \"Fire Formation\" Spell/Trap Card, and no monsters, you can Special Summon this card (from your hand).",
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
}, { name: "Brotherhood of the Fire Fist - Coyote" });
