// GENERATED from 93187568.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(93187568, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "You can Special Summon this card (from your hand) by banishing 1 Spell Card from your Graveyard.",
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
    description: "This card can attack directly.",
    props: ["direct_attack"],
  });
}, { name: "Spell Striker" });
