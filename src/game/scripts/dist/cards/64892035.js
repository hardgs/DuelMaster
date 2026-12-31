// GENERATED from 64892035.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64892035, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card cannot attack the turn it is Normal Summoned.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Tardy Orc" });
