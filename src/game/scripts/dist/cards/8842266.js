// GENERATED from 8842266.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8842266, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Gain 1200 LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 1200,
        who: "me",
      });
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
}, { name: "Poison of the Old Man" });
