// GENERATED from 4059313.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4059313, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "(This card is also always treated as a \"Blaze Accelerator\" card.)\nOne \"The Winged Dragon of Ra\" you control gains the following effects until the end of this turn. This card's activation and effect cannot be negated.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["This card is unaffected by your opponent's card effects.", "When an attack is declared involving this card: You can Tribute any number of ot", "After damage calculation, if this card attacked: You can send all monsters your "], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "tribute",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
              excludeSelf: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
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
}, { name: "Blaze Cannon" });
