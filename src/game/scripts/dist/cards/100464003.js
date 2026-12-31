// GENERATED from 100464003.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(100464003, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When the fourth attack of each turn is declared: You can make this card's ATK become 4000.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        value: 4000,
      });
    },
  });
  c.ignition({
    range: ["hand", "banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish up to 4 cards from your hand, then activate this effect based on the number banished (but you can only use each of these effects of \"Craydeath the Four Dimensional Dragon\" once per turn); ● 1: Special Summon 1 Level 4 or lower monster from your hand.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2: Banish 1 Level 4 or lower monster on the field.", "3: Send 1 DARK monster from your Deck to the GY.", "4: Draw 5 cards instead of 1 for your normal draw during your next Draw Phase."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
              levelMax: 4,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "me",
            where: "deck",
            filter: {
              attribute: "DARK",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "draw",
          n: 5,
          who: "me",
        });
      }
    },
  });
}, { name: "Craydeath the Four Dimensional Dragon" });
