// GENERATED from 80978111.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(80978111, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When your opponent Normal or Special Summons a monster(s) (except during the Damage Step): You can Special Summon this card from your hand to the opponent's field in Defense Position.",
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
}, { name: "Flying \"C\"" });
