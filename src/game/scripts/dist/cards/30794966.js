// GENERATED from 30794966.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(30794966, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "You can Special Summon this card (from your hand) by banishing 1 LIGHT Dragon-Type monster and 1 Dragon-Type Normal Monster from your Graveyard.",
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
}, { name: "Hieratic Dragon of Asar" });
