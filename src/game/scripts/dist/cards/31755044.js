// GENERATED from 31755044.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(31755044, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "You can target 1 Beast-Warrior Xyz Monster you control; attach this card from your hand or field to it as material.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          race: "Beast-Warrior",
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If this card battles an opponent's monster, after damage calculation: Banish tha"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Zoodiac Whiptail" });
