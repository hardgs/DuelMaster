// GENERATED from 4891376.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4891376, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a card or effect is activated in response to another card or effect activation (Quick Effect): You can activate 1 of these effects; ● Negate the first effect, and if you do, destroy that card.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Negate the second effect, and if you do, destroy that card."], "Choose an effect");
      if ((opt === 1)) {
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
}, { name: "Zalen the Shackled Dragon" });
