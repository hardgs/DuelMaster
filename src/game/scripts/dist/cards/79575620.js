// GENERATED from 79575620.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(79575620, (c) => {
  c.trigger({
    event: "attack_declared",
    range: ["monster"],
    speed: 2,
    description: "When this card battles: pay 2000 LP; it gains 3000 ATK until the end of the turn.",
    condition: (g) => {
      let a = g.attack;
      return (((a != null) && (g.lp() > 2000)) && ((a.attacker === g.card) || (a.target === g.card)));
    },
    cost: (g) => {
      g.damage(g.player, 2000, {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.modifyStat(g.card, {
        atk: 3000,
      }, {
        duration: "end_turn",
      });
    },
  });
}, { name: "Injection Fairy Lily" });
