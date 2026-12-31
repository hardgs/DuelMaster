// GENERATED from 23068051.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23068051, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate 1 of these effects; ● Add 1 Wyrm monster from your Deck to your hand.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Send any number of Wyrm monsters from your hand and/or face-up from your field t"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "me",
            where: "hand",
            filter: {
              race: "Wyrm",
              kind: "monster",
              faceUp: true,
            },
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
}, { name: "Waterfall of Dragon Souls" });
