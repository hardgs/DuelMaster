// GENERATED from 46480475.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46480475, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Neither player can Synchro Summon. Send this card to the Graveyard during your 3rd End Phase after activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Discord" });
