// GENERATED from 52869807.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(52869807, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control no cards, you can Special Summon this card (from your hand).",
    condition: (g) => {
      return (((len(g.monsters(g.player)) === 0) && (len(g.spellTraps(g.player)) === 0)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Blackwing - Gust the Backblast" });
