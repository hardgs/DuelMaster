// GENERATED from 58995660.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58995660, (c) => {
  c.ignition({
    range: ["monster"],
    description: "It loses 500 ATK, also it is unaffected by activated Spell/Trap effects, except \"Early Palm Gets the Win\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: -500,
        def: 0,
        dur: "end_turn",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "It gains 1000 ATK, also it can make up to 2 attacks on monsters during each Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 1000,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Early Palm Gets the Win" });
