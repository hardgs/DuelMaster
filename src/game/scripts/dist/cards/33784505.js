// GENERATED from 33784505.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33784505, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Negate the effect of the \"Pot of Greed\" and draw 1 card from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["pot of greed"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
}, { name: "Jar Robber" });
