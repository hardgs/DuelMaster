// GENERATED from 53927679.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53927679, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can send it to the Graveyard to inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Fire Trooper" });
