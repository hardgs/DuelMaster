// GENERATED from 84613836.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84613836, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During your Draw Phase, each time you draw a \"Six Samurai\" Monster Card(s): You can reveal it; Special Summon it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Swiftstrike Armor" });
