// GENERATED from 23837054.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23837054, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Special Summon 2 \"Ogdoadic Tokens\" (Reptile/DARK/Level 2/ATK 0/DEF 0), OR if you have 8 or more \"Ogdoadic\" monsters with different names in your GY, you can apply this effect instead.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 2 Reptile monsters with different names from your GY."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              race: "Reptile",
              kind: "monster",
            },
            n: {
              min: 2,
              max: 2,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Ogdoadic Calling" });
