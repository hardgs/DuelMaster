// GENERATED from 72709014.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(72709014, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Equip only to \"White Magician Pikeru\" or \"Ebon Magician Curran\"; it gains 800 ATK. During a turn that the equipped monster destroyed a Level 5 or higher monster by battle, you can Tribute the equipped monster and this card to Special Summon from your hand or Deck: 1 \"Princess Pikeru\" if you Tributed",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          names: ["white magician pikeru", "ebon magician curran"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 800,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Trial of the Princesses" });
