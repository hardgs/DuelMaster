// GENERATED from 27769400.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(27769400, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If it is your opponent's Battle Phase, a monster you controlled at the start of this Battle Phase was just destroyed, and all monsters you controlled at the start of this Battle Phase (min. 2) have now been destroyed by battle and sent to the GY: You can Special Summon this card from your hand.",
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
}, { name: "Tualatin" });
