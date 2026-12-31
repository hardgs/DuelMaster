// GENERATED from 71069715.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(71069715, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "You can banish this card from your Graveyard, then target up to 3 of your other banished \"D/D\" cards; shuffle them into the Deck.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 3,
        },
        where: "banished",
        who: "me",
        filter: {
          names: ["d/d"],
          excludeSelf: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "D/D Reroll" });
