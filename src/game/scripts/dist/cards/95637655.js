// GENERATED from 95637655.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(95637655, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You cannot Synchro Summon the turn you Special Summon this card.",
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
}, { name: "Backup Warrior" });
