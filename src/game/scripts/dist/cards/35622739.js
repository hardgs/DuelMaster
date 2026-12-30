// GENERATED from 35622739.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35622739, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Gem-Knight\" monster from your GY to your hand, except \"Gem-Knight Quartz\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["gem-knight"],
            exclude: "gem-knight quartz",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Gem-Knight Quartz" });
