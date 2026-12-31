// GENERATED from 85475641.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(85475641, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "When a monster you control, except \"Infernity Avenger\", is destroyed by battle with an opponent's monster and sent to the Graveyard, while you have no cards in your hand, you can Special Summon this card from your Graveyard.",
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
}, { name: "Infernity Avenger" });
