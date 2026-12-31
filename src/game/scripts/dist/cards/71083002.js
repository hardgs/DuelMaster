// GENERATED from 71083002.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(71083002, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects (but you can only use each effect of \"Tachyon Spiral of Destruction\" once per turn); ● If you control a \"Galaxy\" Xyz Monster: Destroy all face-up cards your opponent controls whose effects are negated.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 \"Tachyon\" card in your GY, except \"Tachyon Spiral of Destruction\"; add ", "Target 1 Dragon \"Number\" monster in your GY; Special Summon it in Defense Positi"], "Choose an effect");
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
              names: ["tachyon", "tachyon spiral of destruction"],
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "defense",
        });
      }
    },
  });
}, { name: "Tachyon Spiral of Destruction" });
