// GENERATED from 87836938.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87836938, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can draw 1 card for each Equip Card that was equipped to this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Vylon Vanguard" });
