// GENERATED from 66378485.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(66378485, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a face-up \"Flamvell\" monster, except \"Neo Flamvell Origin\", and your opponent has 3 or less cards in their Graveyard, you can Special Summon this card from your hand.",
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
}, { name: "Neo Flamvell Origin" });
