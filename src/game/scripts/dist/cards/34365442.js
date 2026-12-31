// GENERATED from 34365442.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34365442, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can Tribute 1 \"Ki-sikil\" monster or 1 \"Lil-la\" monster, then activate 1 of the following effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["You can target 1 \"Ki-sikil\" monster or 1 \"Lil-la\" monster you control; it gains ", "When a card or effect is activated that would destroy a card(s) on the field: Yo"], "Choose an effect");
      if ((opt === 2)) {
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
      }
    },
  });
}, { name: "Evil★Twin GG EZ" });
