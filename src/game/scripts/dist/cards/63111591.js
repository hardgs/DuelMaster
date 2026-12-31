// GENERATED from 63111591.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63111591, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Send the top cards of your Deck to the GY, up to the number of Traps with different names from each other in the GYs +1 (max. 4), then you can apply 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 monster from among those cards.", "Set 1 Spell/Trap from among those cards, except \"Crow, the Carrion Cutpurse\". If"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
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
}, { name: "Crow, the Carrion Cutpurse" });
