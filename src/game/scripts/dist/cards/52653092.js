// GENERATED from 52653092.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52653092, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "3 \"Number\" Xyz Monsters with the same Rank\n(This card's original Rank is always treated as 1.) You can also Xyz Summon this card by discarding 1 \"Rank-Up-Magic\" Normal Spell Card, then using a \"Utopia\" monster you control as the Xyz Material. (Transfer its Xyz Materials to this card.) This card's Xy",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Number S0: Utopic ZEXAL" });
