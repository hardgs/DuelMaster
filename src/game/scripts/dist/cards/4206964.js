// GENERATED from 4206964.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(4206964, (c) => {
  c.trigger({
    event: ["normal_summoned", "flip_summoned"],
    range: ["set"],
    speed: 2,
    description: "When your opponent Normal or Flip Summons a monster with 1000 or more ATK: destroy it.",
    condition: (g) => {
      let m = g.eventCard;
      return (((m != null) && (m.controller !== g.player)) && (m.atk >= 1000));
    },
    operation: (g) => {
      g.destroy(g.eventCard);
    },
  });
}, { name: "Trap Hole" });
