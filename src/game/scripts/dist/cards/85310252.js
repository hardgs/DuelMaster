// GENERATED from 85310252.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(85310252, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Up to twice per turn, if this card was Special Summoned by the effect of a \"Dododo\" monster this turn: You can target 1 \"Dododo\" monster you control, then activate 1 of these effects; ● Increase its Level by 1.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["dododo"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Reduce its Level by 1."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "level",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          delta: -1,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Dododo Driver" });
