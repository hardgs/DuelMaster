// GENERATED from 60643553.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(60643553, (c) => {
  c.quick({
    range: ["hand"],
    description: "During either turn, except the End Phase (Quick Effect): You can discard this card; apply this effect this turn. You can only use this effect of \"Ghost Sister & Spooky Dogwood\" once per turn.\r",
    condition: (g) => {
      return true;
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.noBattleDamage(g.player);
      g.log("For the rest of this turn, your LP cannot drop (approximation).");
    },
  });
}, { name: "Ghost Sister & Spooky Dogwood" });
