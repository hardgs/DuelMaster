// GENERATED from 94662235.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94662235, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation of a Spell or Trap Card, or the Normal Summon of a monster, and remove that card from play.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Bending Destiny" });
