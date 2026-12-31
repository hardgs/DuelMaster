// GENERATED from 66719533.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66719533, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can banish 1 \"Metaphys\" card from your hand, and if you do, draw 1 card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Your turn: All monsters on the field lose 500 ATK/DEF, except \"Metaphys\" monster", "Opponent's turn: Change the battle positions of all monsters on the field, excep"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: -500,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Asymmetaphys" });
