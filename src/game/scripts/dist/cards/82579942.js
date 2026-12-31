// GENERATED from 82579942.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(82579942, (c) => {
  c.ignition({
    range: ["hand", "banished"],
    description: "If 3 or more of your LIGHT monsters are banished, you can Special Summon this card (from your hand).",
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
  c.continuous({
    range: ["monster"],
    description: "Once per turn, this card cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
}, { name: "Lightray Madoor" });
