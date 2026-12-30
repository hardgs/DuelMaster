// GENERATED from 83928661.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83928661, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 800 ATK/DEF.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 800,
        def: 800,
        dur: "permanent",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "indestructible_effect",
        dur: "end_turn",
        both: false,
      });
    },
  });
}, { name: "Danger! Feets of Strength!" });
