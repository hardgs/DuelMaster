// GENERATED from 1006081.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(1006081, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card is Normal or Special Summoned: You can target 1 \"Junk\" monster on the field, then activate 1 of these effects; ● Increase its Level by 1.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          names: ["junk"],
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
}, { name: "Junk Changer" });
