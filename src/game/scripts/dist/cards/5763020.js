// GENERATED from 5763020.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(5763020, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "You can remove from play 1 Tuner monster in your Graveyard to Special Summon this card from your hand.",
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
}, { name: "Weeping Idol" });
