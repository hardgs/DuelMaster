// GENERATED from 88358139.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(88358139, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When you Normal or Special Summon a \"Performapal\" monster(s), except \"Performapal Helpprincess\" (except during the Damage Step): You can Special Summon this card from your hand.",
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
}, { name: "Performapal Helpprincess" });
