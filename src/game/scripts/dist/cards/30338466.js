// GENERATED from 30338466.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30338466, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 \"Bujin\" monster in your Graveyard; add that target to your hand.", "Target 1 of your banished \"Bujin\" monsters; send that target to the Graveyard."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
            where: "grave",
            who: "me",
            filter: {
              names: ["bujin"],
              kind: "monster",
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
            where: "banished",
            who: "me",
            filter: {
              names: ["bujin"],
              kind: "monster",
            },
          },
        });
      }
    },
  });
}, { name: "Bujin Regalia - The Sword" });
