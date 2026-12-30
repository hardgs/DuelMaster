// GENERATED from 85684223.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85684223, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Destroy this card when it is targeted by the effect of a Spell, Trap, or Effect Monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Reaper on the Nightmare" });
