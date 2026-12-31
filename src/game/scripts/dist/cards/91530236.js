// GENERATED from 91530236.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(91530236, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Discard 1 card; take 2 cards from your Deck with different names from each other, that are \"Charmer\" monsters, \"Familiar-Possessed\" monsters, and/or \"Possessed\" Spells/Traps, add 1 of them to your hand, and Set the other.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Spirit Charmers" });
