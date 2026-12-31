// GENERATED from 3868277.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(3868277, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 3 \"T.G.\" monsters in your Graveyard; shuffle all 3 into your Deck, then draw 2 cards.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["t.g."],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "TGX3-DX2" });
