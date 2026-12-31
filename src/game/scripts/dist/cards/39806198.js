// GENERATED from 39806198.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(39806198, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent controls a monster, and all monsters you control are face-up \"Gimmick Puppet\" monsters (min. 1), you can Special Summon this card (from your hand).",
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
}, { name: "Gimmick Puppet Magnet Doll" });
