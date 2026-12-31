// GENERATED from 94766498.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(94766498, (c) => {
  c.ignition({
    range: ["hand"],
    description: "During your turn, if you have activated a \"Chronomaly\" Spell Card previously this turn, you can Special Summon this card (from your hand).",
    condition: (g) => {
      return ((g.isMyTurn != null && g.isMyTurn !== false) ? (g.freeMonsterZones(g.player) > 0) : g.isMyTurn);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Chronomaly Aztec Mask Golem" });
