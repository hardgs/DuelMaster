// GENERATED from 35866404.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(35866404, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls a face-up Xyz Monster, you can Special Summon this card (from your hand) in face-up Attack Position.",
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
}, { name: "Grandram" });
