// GENERATED from 19680539.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(19680539, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a LIGHT Normal Monster, you can Special Summon this card (from your hand) in Defense Position.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "defense",
        });
      }
    },
  });
}, { name: "Noble Knight Gawayn" });
