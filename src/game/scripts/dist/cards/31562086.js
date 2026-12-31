// GENERATED from 31562086.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31562086, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects, but skip your next Battle Phase after activation; ● Add 1 \"Runick\" card from your Deck to your hand, except \"Runick Tip\", then banish the top card of your opponent's Deck.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 \"Runick\" monster from your Extra Deck to the Extra Monster Zone"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck"],
            filter: {
              names: ["runick"],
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
    },
  });
}, { name: "Runick Tip" });
