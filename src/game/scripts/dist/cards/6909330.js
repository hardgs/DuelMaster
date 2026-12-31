// GENERATED from 6909330.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6909330, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "During the Main Phase, if exactly 1 monster with less ATK than your LP is Summoned and you have \"Z-ONE\" in your GY: Destroy that monster, and if you do, take 800 damage, then inflict 800 damage to your opponent.",
    operation: async (g) => {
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
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
}, { name: "Soul Binding Gate" });
