// GENERATED from 72989439.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(72989439, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Cannot be Normal Summoned/Set. Must first be Special Summoned (from your hand) by banishing 1 LIGHT and 1 DARK monster from your GY. Once per turn, you can activate 1 of these effects.\r",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Black Luster Soldier - Envoy of the Beginning" });
