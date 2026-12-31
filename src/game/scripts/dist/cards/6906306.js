// GENERATED from 6906306.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6906306, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Gains the following effects, based on the Attributes of its attached materials.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["FIRE: When this card declares an attack on a monster with higher ATK: You can ma", "WATER: Once per opponent's turn (Quick Effect): You can target 1 card you contro"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "scaleStat",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          key: "atk",
          factor: 2,
          dur: "permanent",
        });
      }
    },
  });
}, { name: "Rubysapphirus, the Adamant Jewel" });
