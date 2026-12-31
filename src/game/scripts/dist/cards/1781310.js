// GENERATED from 1781310.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1781310, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When there are face-up WIND, WATER, FIRE and EARTH monster(s) on the field: Apply 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Destroy all monsters your opponent controls.", "Destroy all Spell and Trap Cards your opponent controls.", "Discard 2 random cards from your opponent's hand.", "Draw 2 cards."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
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
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "discard",
          n: 2,
          filter: [],
        });
      }
      if ((opt === 4)) {
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "me",
        });
      }
    },
  });
}, { name: "Fuh-Rin-Ka-Zan" });
