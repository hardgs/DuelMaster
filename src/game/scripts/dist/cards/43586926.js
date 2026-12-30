// GENERATED from 43586926.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(43586926, (c) => {
  c.trigger({
    event: "phase_start",
    range: ["grave"],
    description: "End Phase (if destroyed this turn): Special Summon this card from your GY with 1000 ATK/DEF.",
    condition: (g) => {
      return ((((g.event.phase === "end") && (g.event.player === g.player)) && (g.card.location === "grave")) && (g.freeMonsterZones(g.player) > 0));
    },
    limit: {
      count: 1,
    },
    operation: (g) => {
      g.specialSummon(g.card);
      g.modifyStat(g.card, {
        setAtk: 1000,
        setDef: 1000,
      }, {
        duration: "permanent",
      });
    },
  });
}, { name: "Twin-Headed Behemoth" });
