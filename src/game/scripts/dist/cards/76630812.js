// GENERATED from 76630812.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76630812, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Roll a six-sided die twice, and apply these effects for the rest of this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["All monsters you control that mention \"Dark Time Wizard\" gain ATK/DEF equal to t", "All monsters your opponent controls lose ATK/DEF equal to the total x 200. If yo"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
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
}, { name: "Graceful & Skull Dice" });
