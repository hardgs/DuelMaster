// GENERATED from 8822710.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(8822710, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls 2 or more monsters, including a LIGHT monster, you can Special Summon this card from your hand.",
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
}, { name: "Ally of Justice Cosmic Gateway" });
