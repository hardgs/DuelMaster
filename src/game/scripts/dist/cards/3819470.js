// GENERATED from 3819470.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(3819470, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Pay 1000 LP: negate the activation of a Trap Card and destroy it.",
    condition: (g) => {
      let l = g.chainLink;
      return ((((l != null) && (l.player !== g.player)) && l.card.isTrap()) && (g.lp() > 1000));
    },
    cost: (g) => {
      g.damage(g.player, 1000, {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: true,
      });
    },
  });
}, { name: "Seven Tools of the Bandit" });
