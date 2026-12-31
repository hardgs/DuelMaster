// GENERATED from 67757079.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(67757079, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Tribute 1 face-up \"Moja\" you control to Special Summon this card from your hand or Graveyard.",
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
}, { name: "King of the Beasts" });
