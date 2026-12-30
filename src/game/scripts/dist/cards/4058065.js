// GENERATED from 4058065.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4058065, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can banish 1 monster from your Graveyard;",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 300,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Evilswarm Salamandra" });
