// GENERATED from 29867611.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(29867611, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 \"Amazement\" monster you control or 1 face-up monster your opponent controls; equip this card to it. You can apply the following effect, based on which player controls the equipped monster; ● You: The equipped monster gains 500 ATK. If it would be destroyed by battle or card effect, you can ",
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
      let opt = await g.selectOption(g.player, ["Your opponent: The equipped monster loses 500 ATK for each of your \"Attraction\" "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "target",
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
}, { name: "Amaze Attraction Majestic Merry-Go-Round" });
