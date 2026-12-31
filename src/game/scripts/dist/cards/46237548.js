// GENERATED from 46237548.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(46237548, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "If you have exactly 3 Normal Monsters in your Graveyard, you can Special Summon this card from your hand by removing from play 2 Normal Monsters from your Graveyard.",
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
}, { name: "Knight of the Red Lotus" });
