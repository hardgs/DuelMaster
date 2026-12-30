// GENERATED from 46008667.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46008667, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It cannot be targeted by an opponent's card effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "cannot_be_targeted",
        dur: "end_turn",
      });
    },
  });
}, { name: "Noble Arms - Excaliburn" });
