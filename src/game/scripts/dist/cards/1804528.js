// GENERATED from 1804528.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1804528, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When this face-down card is destroyed and sent to the Graveyard, your opponent selects and executes 1 of the following effects: ● Discard 1 random card in their hand.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Select 1 monster on their side of the field and destroy it."], "Choose an effect");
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
}, { name: "Dark Coffin" });
