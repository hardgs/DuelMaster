// GENERATED from 63211608.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(63211608, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you negate the activation of a Spell Card, Trap Card, or Effect Monster's effect activated by your opponent, you can Special Summon this card from your hand.",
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
}, { name: "Genex Ally Reliever" });
