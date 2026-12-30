// GENERATED from 7127502.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7127502, (c) => {
  c.ignition({
    range: ["spell"],
    description: "Negate the effects of face-up Pendulum Monsters while your opponent controls them.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Lector Pendulum, the Dracoverlord" });
