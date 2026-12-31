// GENERATED from 89238128.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(89238128, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Battle Phase (Quick Effect): You can target 1 Cyberse monster this card points to and activate 1 of these effects; ● It gains 2000 ATK until the end of this turn.",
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
          race: "Cyberse",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["It can make up to 2 attacks on monsters during each Battle Phase this turn. This"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "cannot_attack",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Cyberse Accelerator" });
