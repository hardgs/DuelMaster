// GENERATED from 15216188.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(15216188, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "(This card is always treated as a \"Metalmorph\" card.)\nIf a monster(s) you control is destroyed by battle or an opponent's card effect: Target 1 of those monsters; Special Summon it, then if you Special Summoned a Level 5 or higher Machine monster by this effect and have a \"Metalmorph\" Trap on your f",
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
      let opt = await g.selectOption(g.player, ["Destroy as many monsters your opponent controls as possible, then you can inflic"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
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
      }
    },
  });
}, { name: "Time Engine" });
