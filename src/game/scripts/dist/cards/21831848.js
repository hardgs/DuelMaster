// GENERATED from 21831848.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(21831848, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Banish 3 \"Gagaga\" monsters from your Graveyard; draw 2 cards.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 3,
        filter: {
          names: ["gagaga"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Gagagadraw" });
