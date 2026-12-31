// GENERATED from 19275188.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(19275188, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Battle Phase, if your opponent controls more monsters than you do: Special Summon 1 \"War Rock\" monster from your Deck, and if you activated this card during your opponent's turn, for the rest of this turn while you control the face-up Special Summoned monster, your opponent's monsters can",
    condition: (g) => {
      return (len(g.monsters(g.opponent)) > len(g.monsters(g.player)));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["war rock"],
            race: "Rock",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "War Rock Generations" });
