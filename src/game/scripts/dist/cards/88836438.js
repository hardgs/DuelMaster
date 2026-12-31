// GENERATED from 88836438.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88836438, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Banish 1 \"Springans\", \"Therion\" or \"Spright\" card from your hand or GY, then activate 1 of these effects; ● Special Summon 1 \"Springans\" monster from your Deck.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 \"Therion\" monster from your GY.", "Banish 1 Level/Rank/Link 2 monster you control and 1 card your opponent controls"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              names: ["therion"],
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
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
              isLink: true,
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
}, { name: "Spright Smashers" });
