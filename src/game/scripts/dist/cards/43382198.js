// GENERATED from 43382198.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43382198, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate its effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Banish it (face-down).",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: true,
      });
    },
  });
}, { name: "Card Crawl" });
