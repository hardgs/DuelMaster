// GENERATED from 65192027.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(65192027, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Cannot be Normal Summoned/Set. Must be Special Summoned (from your hand) by having exactly 3 DARK monsters in your GY. You can banish 1 DARK monster from your GY, then target 1 card on the field; destroy that target.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Dark Armed Dragon" });
