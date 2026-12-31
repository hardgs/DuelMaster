// GENERATED from 46565218.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(46565218, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) to your opponent's field in Defense Position, by Tributing 1 monster they control.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "defense",
        });
      }
    },
  });
}, { name: "Santa Claws" });
