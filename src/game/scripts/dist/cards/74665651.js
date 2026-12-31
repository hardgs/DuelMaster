// GENERATED from 74665651.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(74665651, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the End Phase: You can banish this card; activate 1 \"Dream Mirror of Terror\" directly from your hand or Deck. \"Dream Mirror\" monsters you control cannot be targeted by your opponent's card effects, or their monsters' attacks, except your \"Dream Mirror\" monster(s) with the highest Level. This ",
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
}, { name: "Dream Mirror of Joy" });
