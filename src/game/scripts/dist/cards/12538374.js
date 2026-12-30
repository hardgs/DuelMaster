// GENERATED from 12538374.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(12538374, (c) => {
  c.trigger({
    event: "phase_start",
    range: ["grave"],
    description: "Once per turn, during your Standby Phase (if you control no monsters): Special Summon this card from your GY.",
    condition: (g) => {
      return (((((g.event.phase === "standby") && (g.event.player === g.player)) && (g.card.location === "grave")) && (len(g.monsters(g.player)) === 0)) && (g.freeMonsterZones(g.player) > 0));
    },
    limit: {
      count: 1,
    },
    operation: (g) => {
      g.specialSummon(g.card, {
        position: "attack",
      });
    },
  });
}, { name: "Treeborn Frog" });
