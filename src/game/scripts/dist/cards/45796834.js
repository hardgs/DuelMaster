// GENERATED from 45796834.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45796834, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card gains the following effect(s), based on the number of Equip Cards equipped to it.\n● 1+: Gains 1000 ATK for each Equip Card equipped to it.\n● 2+: Your opponent cannot activate monster effects during the Battle Phase.\n● 3+: When your opponent's card or effect is activated that targets this c",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 1000,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        dur: "end_turn",
      });
    },
  });
}, { name: "Maha Vailo, Light of the Heavens" });
