// GENERATED from 36523152.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(36523152, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "If you have no Spell/Trap Cards in your Graveyard, you can Special Summon this card (from your hand).",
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
}, { name: "Superheavy Samurai Big Waraji" });
