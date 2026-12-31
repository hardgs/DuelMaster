// GENERATED from 10131855.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(10131855, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "When an opponent's monster activates its effect, if you have 3 or more cards in your hand (except during the Damage Step): You can target 1 \"Dark World\" monster on the field; return it to the hand, and if you do, the activated effect becomes \"Discard 1 random card from your opponent's hand\".",
    condition: (g) => {
      return (len(g.hand(g.player)) >= 3);
    },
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
          names: ["dark world"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Dark World Brainwashing" });
