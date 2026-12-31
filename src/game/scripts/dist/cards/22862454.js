// GENERATED from 22862454.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22862454, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If a card(s) you control would be destroyed by battle or card effect, you can destroy 1 of your monsters this card points to, instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Proxy Dragon" });
