// GENERATED from 53982768.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53982768, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of monsters destroyed by battle with Fiend monsters you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Dark Ruler Ha Des" });
