// GENERATED from 99505609.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(99505609, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Choose 1 monster in a column with cards in all its zones, and destroy as many of those cards as possible, except this card, then each player draws 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "both",
      });
    },
  });
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "You can banish this card from your GY, then activate 1 of these effects; ● Destroy 5 monsters in your Main Monster Zone, or 5 cards in your Spell & Trap Zone, then draw 2 cards.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Destroy 5 monsters in your opponent's Main Monster Zone, or 5 cards in their Spe"], "Choose an effect");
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
              min: 5,
              max: 5,
            },
          },
        });
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "opponent",
        });
      }
    },
  });
}, { name: "Bingo!" });
