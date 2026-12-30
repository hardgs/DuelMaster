// GENERATED from 29401950.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(29401950, (c) => {
  c.trigger({
    event: ["normal_summoned", "special_summoned"],
    range: ["set"],
    speed: 2,
    description: "When your opponent summons a monster with 1500 or more ATK: destroy it and banish it.",
    condition: (g) => {
      let m = g.eventCard;
      return (((m != null) && (m.controller !== g.player)) && (m.atk >= 1500));
    },
    operation: (g) => {
      g.banish(g.eventCard);
    },
  });
}, { name: "Bottomless Trap Hole" });
