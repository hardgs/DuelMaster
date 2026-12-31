// GENERATED from 71353388.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(71353388, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls a face-up Synchro Monster(s) and you control no face-up Synchro Monsters, you can Special Summon this card from your hand.",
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
}, { name: "Reed Butterfly" });
