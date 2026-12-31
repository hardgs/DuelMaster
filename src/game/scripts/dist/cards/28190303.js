// GENERATED from 28190303.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(28190303, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If the only face-up monster you control is 1 \"Blackwing\" monster other than \"Blackwing - Gladius the Midnight Sun\", you can Special Summon this card (from your hand).",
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
}, { name: "Blackwing - Gladius the Midnight Sun" });
