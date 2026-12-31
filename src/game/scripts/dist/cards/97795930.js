// GENERATED from 97795930.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(97795930, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 \"Phantasm Spiral Dragon\" you control; when it destroys 3 Effect Monsters your opponent controls, by battle, while equipped with 3 or more \"Phantasm Spiral\" Equip Spell Cards with different names, you win the Duel. If \"Umi\" is on the field, you can activate this card from your hand. If a Nor",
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
          names: ["phantasm spiral dragon"],
          race: "Dragon",
        },
      });
    },
    operation: async (g) => {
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
    },
  });
}, { name: "Phantasm Spiral Assault" });
