// GENERATED from 5309481.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5309481, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of Effect Monsters destroyed by battle with Zombie-Type monsters you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Revived King Ha Des" });
