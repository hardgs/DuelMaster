// GENERATED from 77121851.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(77121851, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "During the End Phase of the turn this card was sent to the Graveyard: You can send to the Graveyard 1 Beast, Beast-Warrior, or Winged Beast-Type monster from your hand or your side of the field; Special Summon this card from your Graveyard.",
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
}, { name: "Manticore of Darkness" });
