// GENERATED from 90727556.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(90727556, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "At the start of your Main Phase 1, if you control no Spell/Trap Cards: You can Special Summon this card from your Graveyard.",
    condition: (g) => {
      let $0;
      return (T($0 = (((g.phase === "main1") || (("main1" === "main1") && (g.phase === "main2"))) && g.isMyTurn)) ? (g.freeMonsterZones(g.player) > 0) : $0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Steelswarm Scout" });
