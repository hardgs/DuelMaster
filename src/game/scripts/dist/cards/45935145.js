// GENERATED from 45935145.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45935145, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Return it to the Deck.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Wollow, Founder of the Drudge Dragons" });
