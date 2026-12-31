// GENERATED from 64104037.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(64104037, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If only your opponent controls a monster, you can Special Summon this card (from your hand).",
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
    description: "Cannot be destroyed by battle, except with monsters Special Summoned from the Extra Deck.",
    props: ["indestructible_battle"],
  });
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props: ["piercing"],
  });
}, { name: "Ghost Lancer, the Underworld Spearman" });
