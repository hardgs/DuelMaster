// GENERATED from 68543408.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(68543408, (c) => {
  c.ignition({
    range: ["grave"],
    description: "When you Synchro Summon \"Stardust Dragon\", you can Special Summon this card from your Graveyard in face-up Attack Position.",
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
}, { name: "Stardust Xiaolong" });
