// GENERATED from 19353570.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(19353570, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When you Normal Summon a Level 3 monster: You can Special Summon this card from your hand.",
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
}, { name: "Kagemucha Knight" });
