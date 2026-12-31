// GENERATED from 9718968.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(9718968, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If a face-up Xyz Monster is on the field, you can Special Summon this card (from your hand) in face-up Defense Position.",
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
}, { name: "Photon Slasher" });
