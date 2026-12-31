// GENERATED from 3606728.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(3606728, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can target 1 \"Gagaga Magician\" you control; this card's Level becomes the Level of that monster.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          names: ["gagaga magician"],
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When it is Xyz Summoned: You can target 1 Special Summoned monster your opponent"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "setStat",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          key: "atk",
          value: 0,
        });
      }
    },
  });
}, { name: "Gagaga Girl" });
