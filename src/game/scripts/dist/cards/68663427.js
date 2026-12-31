// GENERATED from 68663427.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(68663427, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "(This card is always treated as an \"Armored Xyz\" card.)\nAn Xyz Monster equipped with this card gains these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Cannot be destroyed by battle.", "Once per turn, if this card battled this turn (Quick Effect): You can return 1 c"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "extraSummon",
          kind: "xyz",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
              attribute: "WATER",
              kind: "monster",
              isXyz: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          mats: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Reincarnation Unveiling Mail" });
