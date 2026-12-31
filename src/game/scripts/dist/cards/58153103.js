// GENERATED from 58153103.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58153103, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card was Special Summoned by the effect of an \"Armed Dragon\" monster, it gains the following effects based on its ATK.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: Its name becomes \"Armed Dragon LV10\".", "10+: Control of it cannot switch.", "100+: Cannot be destroyed by battle.", "1000+: Once per opponent's turn (Quick Effect): You can send 1 card from your ha", "10000+: Once per turn: You can destroy all other cards on the field."], "Choose an effect");
      if ((opt === 4)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "me",
            where: "hand",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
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
          atk: 1000,
          dur: "end_turn",
        });
      }
      if ((opt === 5)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              excludeSelf: true,
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Armed Dragon Thunder LV10" });
