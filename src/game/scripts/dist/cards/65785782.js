// GENERATED from 65785782.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(65785782, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Add 1 monster that mentions \"Atlantis, City of the Sea Dragon\" from your Deck to your hand, then if you control \"Atlantis, City of the Sea Dragon\", you can negate the effects of 1 Effect Monster your opponent controls, until the end of this turn. If you control \"Umi\": You can banish this card from y",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            attribute: "WATER",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
    },
  });
}, { name: "Call of Atlantis" });
