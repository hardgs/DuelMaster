// GENERATED from 72657739.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(72657739, (c) => {
  c.ignition({
    range: ["monster"],
    description: "During your next Standby Phase after this card was sent from the field to the Graveyard by the effect of a Continuous Spell Card: Special Summon this card from the Graveyard.",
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
}, { name: "Malice Doll of Demise" });
