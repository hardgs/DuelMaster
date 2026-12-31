// GENERATED from 66994718.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66994718, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When a Spell/Trap Card is activated while you control a \"Raidraptor\" card: Negate the activation, and if you do, destroy that card.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Raptor's Gust" });
