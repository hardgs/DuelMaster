// GENERATED from 42141493.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(42141493, (c) => {
  c.quick({
    range: ["hand"],
    description: "If you control no cards (Quick Effect): You can discard this card; apply these effects this turn.\r",
    condition: (g) => {
      return true;
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "cost",
      });
      g.setFlag(g.card, "maxx", g.turn);
    },
    operation: (g) => {
    },
  });
  c.trigger({
    event: "special_summoned",
    range: ["grave"],
    description: "Each time your opponent Special Summons this turn: draw 1 card.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(((g.flag(g.card, "maxx") === g.turn) && g.eventCard))) ? (g.eventCard.controller !== g.player) : $0);
    },
    operation: (g) => {
      g.draw(g.player, 1);
    },
  });
}, { name: "Mulcharmy Fuwalos" });
