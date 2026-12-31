// GENERATED from 82308875.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82308875, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 Xyz Material from this card; roll a six-sided die twice and this card's ATK becomes the larger number rolled x 700 until your opponent's next End Phase, then if the total roll was exactly 7, apply 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Send all other cards on the field to the Graveyard.", "Special Summon 1 monster from your hand or from either Graveyard.", "Draw 3 cards, then discard 2 cards."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: {
              excludeSelf: true,
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["grave", "hand"],
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "draw",
          n: 3,
          who: "me",
        });
        await kit_op(g, {
          op: "discard",
          n: 2,
          filter: [],
        });
      }
    },
  });
}, { name: "Number 7: Lucky Straight" });
