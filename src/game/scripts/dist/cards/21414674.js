// GENERATED from 21414674.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(21414674, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a \"Magic Hand\", \"Fire Hand\", or \"Ice Hand\", you can Special Summon this card (from your hand).",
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
}, { name: "Prominence Hand" });
