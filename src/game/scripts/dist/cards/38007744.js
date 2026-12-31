// GENERATED from 38007744.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(38007744, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls a card and you control no cards, you can Special Summon this card (from your hand).",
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
}, { name: "Chronomaly Moai Carrier" });
