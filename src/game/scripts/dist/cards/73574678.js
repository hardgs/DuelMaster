// GENERATED from 73574678.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73574678, (c) => {
  c.ignition({
    range: ["monster"],
    description: "It loses 500 ATK until the end of this turn.",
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
}, { name: "Amazoness Blowpiper" });
