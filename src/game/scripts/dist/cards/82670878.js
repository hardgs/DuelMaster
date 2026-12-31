// GENERATED from 82670878.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(82670878, (c) => {
  c.ignition({
    range: ["hand"],
    description: "During your opponent's turn, when your opponent declares a second direct attack during the same Battle Phase, you can Special Summon this card from your hand.",
    condition: (g) => {
      return (!((g.isMyTurn != null && g.isMyTurn !== false)) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Ogre of the Scarlet Sorrow" });
