// GENERATED from 49721904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(49721904, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a \"Six Samurai\" monster with a different name, you can Special Summon this card (from your hand).",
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
    description: "While you control 2 or more other \"Six Samurai\" monsters, this card gains 300 ATK and DEF.",
    stat: {
      atk: 300,
      def: 300,
    },
  });
}, { name: "Legendary Six Samurai - Kizan" });
