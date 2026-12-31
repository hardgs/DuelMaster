// GENERATED from 96287685.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96287685, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time \"Jar of Greed\" is activated, draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Jar Turtle" });
