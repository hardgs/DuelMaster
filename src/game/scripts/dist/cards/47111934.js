// GENERATED from 47111934.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(47111934, (c) => {
  c.ignition({
    range: ["grave"],
    description: "If the only monster you control is \"Worm Xex\", you can Special Summon this card from your Graveyard in face-down Defense Position.",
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
}, { name: "Worm Yagan" });
