// GENERATED from 43382198.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(43382198, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can choose either 5, 10, or 15 and banish (face-down) the same number of cards from the top your Deck, then target 1 face-up monster on the field; apply the appropriate effect to it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["5: Its ATK/DEF become 0.", "10: Negate its effects.", "15: Banish it (face-down)."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "setStat",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          key: "def",
          value: 0,
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "negated_effects",
          dur: "permanent",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          faceDown: true,
        });
      }
    },
  });
}, { name: "Card Crawl" });
