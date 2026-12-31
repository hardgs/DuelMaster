// GENERATED from 64379261.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(64379261, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When you Normal Summon a Rock-Type monster: You can Special Summon this card from your hand.",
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
}, { name: "Gorgonic Gargoyle" });
