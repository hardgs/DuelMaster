// GENERATED from 98045062.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98045062, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 face-up monster your opponent controls; change that target's battle pos", "Tribute 1 monster, then target 1 face-up monster your opponent controls; take co"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "tribute",
          sel: {
            t: "cards",
            who: "both",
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
        await kit_op(g, {
          op: "control",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          who: "me",
        });
      }
    },
  });
}, { name: "Enemy Controller" });
