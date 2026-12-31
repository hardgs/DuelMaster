// GENERATED from 64161630.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(64161630, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 Xyz Monster; during the End Phase, Special Summon from your Extra Deck, 1 \"Number\" monster with the same Type, but 1 Rank lower, as the Tributed monster had when it was on the field.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          kind: "monster",
          isXyz: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Purge Ray" });
