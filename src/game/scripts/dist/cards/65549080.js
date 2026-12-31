// GENERATED from 65549080.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(65549080, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand by returning 1 face-up \"Mist Valley\" monster you control to the hand.",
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
}, { name: "Mist Condor" });
