// GENERATED from 83880087.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83880087, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "When a monster's attack is negated: Activate 1 of these effects; ● It becomes the End Phase of this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 \"Utopia\" Xyz Monster you control; its ATK becomes double its original A"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "scaleStat",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          key: "atk",
          factor: 2,
          dur: "end_turn",
        });
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "self",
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
}, { name: "Light Wing Shield" });
