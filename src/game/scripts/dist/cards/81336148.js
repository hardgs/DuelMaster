// GENERATED from 81336148.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(81336148, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If a Warrior-Type monster you control attacks your opponent's monster, and the opponent's monster is not destroyed by battle, at the end of the Damage Step you can Special Summon this card from your hand.",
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
}, { name: "Sword Master" });
