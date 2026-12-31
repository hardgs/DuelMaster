// GENERATED from 10925955.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(10925955, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control a face-up WATER monster, activate 1 of these effects. If you control a face-up WATER Ritual Monster, you can activate both of these effects: ● Look at all Set cards in your opponent's Spell & Trap Card Zones.",
    condition: (g) => {
      return (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          kind: "monster",
        },
      }, g)) > 0);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Look at the 2 top cards of either player's Deck and return them to the top of th"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "top",
        });
      }
    },
  });
}, { name: "Contact with the Aquamirror" });
