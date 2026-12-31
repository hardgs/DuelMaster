// GENERATED from 49604192.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(49604192, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you have a \"Mitsurugi\" Ritual Spell in your GY: Tribute 3 monsters whose original names are \"Ame no Murakumo no Mitsurugi\", \"Futsu no Mitama no Mitsurugi\", and \"Ame no Habakiri no Mitsurugi\"; make your opponent banish exactly 8 cards from their hand, Extra Deck, field, and/or GY.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 3,
        filter: {
          names: ["ame no murakumo no mitsurugi"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Mitsurugi Tempest" });
