// GENERATED from 55262310.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(55262310, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 \"Amazement\" monster you control or 1 face-up monster your opponent controls; equip this card to it. You can activate the following effect, based on which player controls the equipped monster; ● You: Target 1 card in your opponent's GY; change the equipped monster's battle position, and if y",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          names: ["amazement"],
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Your opponent: Increase the equipped monster's Level by 1 (until the end of this"], "Choose an effect");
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
          delta: 1,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Amaze Attraction Rapid Racing" });
