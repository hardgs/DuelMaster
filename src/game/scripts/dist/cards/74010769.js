// GENERATED from 74010769.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(74010769, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "If your opponent controls a monster, and all the monsters (if any) on your side of the field and in your Graveyard are FIRE (and only FIRE), you can Special Summon this card (from your hand).",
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
    description: "Your opponent cannot target this card with card effects.",
    props: ["cannot_be_targeted"],
  });
}, { name: "Hazy Flame Griffin" });
