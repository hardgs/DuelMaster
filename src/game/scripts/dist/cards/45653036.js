// GENERATED from 45653036.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45653036, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Select 1 \"Cloudian\" monster you control. Reduce that monster's ATK by 1000 or 2000 points, and apply the appropriate effect: ● 1000 points: Destroy 1 Spell or Trap Card your opponent controls.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2000 points: Destroy 2 cards your opponent controls."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: [],
            n: {
              min: 2,
              max: 2,
            },
          },
        });
      }
    },
  });
}, { name: "Rain Storm" });
