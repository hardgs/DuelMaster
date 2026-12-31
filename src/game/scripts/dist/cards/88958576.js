// GENERATED from 88958576.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(88958576, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "If you have 3 or more \"Laval\" monsters with different names in your Graveyard, you can Special Summon this card (from your hand).",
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
}, { name: "Laval Burner" });
