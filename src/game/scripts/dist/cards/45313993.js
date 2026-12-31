// GENERATED from 45313993.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(45313993, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When you Normal Summon a \"Resonator\" monster: You can Special Summon this card from your hand, but its ATK becomes halved.",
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
}, { name: "Red Warg" });
