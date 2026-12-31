// GENERATED from 85967160.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(85967160, (c) => {
  c.ignition({
    range: ["monster"],
    description: "While your LP is higher than your opponent's, if a Plant-Type monster you control attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    condition: (g) => {
      return (g.lp(g.player) > g.lp(g.opponent));
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "if you gain LP: This card gains 1000 ATK and DEF until the end of your opponent's turn.",
    stat: {
      atk: 1000,
      def: 1000,
    },
  });
}, { name: "Aromage Bergamot" });
