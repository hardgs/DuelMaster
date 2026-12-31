// GENERATED from 79205581.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79205581, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During the Battle Phase, you can send 1 card you control to the Graveyard, except this card, to end the Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Scrubbed Raid" });
