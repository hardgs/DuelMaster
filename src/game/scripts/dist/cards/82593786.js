// GENERATED from 82593786.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(82593786, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can banish this card from your Graveyard;",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "grave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Bacon Saver" });
