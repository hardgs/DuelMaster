// GENERATED from 2196767.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2196767, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn, you can toss a coin 3 times and apply the appropriate effect: ● 3 Heads: Destroy all monsters your opponent controls.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2 Heads: Discard 1 random card from your opponent's hand.", "1 Head: Destroy 1 card you control.", "3 Tails: Discard your entire hand."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Gambler of Legend" });
