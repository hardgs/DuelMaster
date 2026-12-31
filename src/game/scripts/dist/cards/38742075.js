// GENERATED from 38742075.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38742075, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate any Spell effects that target a Warrior-Type monster you control, and if you do, destroy that card.",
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
    },
  });
}, { name: "Frontier Wiseman" });
