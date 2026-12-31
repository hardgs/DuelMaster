// GENERATED from 4545854.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4545854, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When an Xyz Monster battles another monster, that Xyz Monster gains 200 ATK & DEF x its Rank, during damage calculation only.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 200,
        dur: "end_turn",
      });
    },
  });
}, { name: "Xyz Territory" });
