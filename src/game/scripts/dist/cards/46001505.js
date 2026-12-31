// GENERATED from 46001505.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46001505, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● During your opponent's Battle Phase: Your opponent gains 1000 LP, then end the Battle Phase.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When your opponent activates a monster effect while they control more cards than"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck", "grave"],
            filter: {
              names: ["red dragon archfiend", "hot red dragon archfiend"],
              race: "Dragon",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Champion's Pulse" });
