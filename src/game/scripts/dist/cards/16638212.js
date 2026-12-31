// GENERATED from 16638212.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(16638212, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by banishing 1 face-up monster you control.",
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
}, { name: "D.D. Sprite" });
