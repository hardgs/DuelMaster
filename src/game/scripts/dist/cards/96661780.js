// GENERATED from 96661780.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(96661780, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your LP are lower than your opponent's: Target 1 monster you control with \"Gate Guardian\" in its original name; halve your opponent's LP, then that monster gains ATK equal to your opponent's LP.",
    condition: (g) => {
      return (g.lp(g.player) < g.lp(g.opponent));
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["gate guardian"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish this card from your GY; add 1 of your \"Sanga of the Thunder\", \"Kazejin\", or \"Suijin\" that is banished or in your Deck to your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Riryoku Guardian" });
