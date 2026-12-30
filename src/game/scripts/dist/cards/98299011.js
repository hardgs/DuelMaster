// GENERATED from 98299011.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(98299011, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Gain 300 LP for each monster on the field.",
    condition: (g) => {
      return (len(g.cards({
        player: "both",
        location: "monster",
      })) > 0);
    },
    operation: (g) => {
      g.heal(g.player, (300 * len(g.cards({
        player: "both",
        location: "monster",
      }))));
    },
  });
}, { name: "Gift of The Mystical Elf" });
