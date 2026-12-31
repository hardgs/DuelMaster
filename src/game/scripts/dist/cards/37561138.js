// GENERATED from 37561138.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37561138, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 \"Gravekeeper's\" monster from your Deck to your hand.", "Immediately after this effect resolves, Normal Summon 1 \"Gravekeeper's\" monster."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["gravekeeper's"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Necrovalley Throne" });
