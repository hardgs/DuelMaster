// GENERATED from 41309158.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(41309158, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "xyz_summoned",
    description: "When this card is Xyz Summoned: You can target 1 Defense Position monster on the field; change that target to face-up Attack Position.",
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
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When this card inflicts battle damage to your opponent: You can detach 1 Xyz Mat"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "damage",
          n: 1000,
          who: "opponent",
        });
      }
    },
  });
}, { name: "CXyz Mechquipped Djinn Angeneral" });
