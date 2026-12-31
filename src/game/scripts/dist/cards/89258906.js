// GENERATED from 89258906.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(89258906, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If this card is added from your Deck to your hand by a card effect: You can Special Summon this card from your hand.",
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
}, { name: "Blackwing - Breeze the Zephyr" });
