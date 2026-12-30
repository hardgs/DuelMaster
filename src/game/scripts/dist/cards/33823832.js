// GENERATED from 33823832.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33823832, (c) => {
  c.ignition({
    range: ["spell"],
    description: "You can Special Summon this card from your Pendulum Zone.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Performapal Fire Mufflerlion" });
