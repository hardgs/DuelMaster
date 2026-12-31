// GENERATED from 42024143.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(42024143, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "If you have 2 or more \"X-Saber\" monsters in your Graveyard and control no monsters, you can Special Summon this card from your hand.",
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
}, { name: "XX-Saber Gardestrike" });
