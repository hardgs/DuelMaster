// GENERATED from 79649195.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79649195, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation of an Equip Spell Card and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Armor Break" });
