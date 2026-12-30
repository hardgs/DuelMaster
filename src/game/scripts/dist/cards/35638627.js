// GENERATED from 35638627.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35638627, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of Effect Monsters destroyed by battle with this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Worm Warlord" });
