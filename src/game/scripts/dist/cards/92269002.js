// GENERATED from 92269002.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92269002, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects (but you can only use each effect of \"Tri-Brigade Hammer\" once per turn); ● Add 1 \"Tri-Brigade\" Spell/Trap from your Deck to your hand, except \"Tri-Brigade Hammer\".",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Banish any number of \"Tri-Brigade\" cards from your GY; Special Summon 1 \"Tri-Bri"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "me",
            where: "grave",
            filter: {
              names: ["tri-brigade"],
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck", "banished"],
            filter: {
              names: ["tri-brigade"],
              kind: "monster",
              isLink: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Tri-Brigade Hammer" });
