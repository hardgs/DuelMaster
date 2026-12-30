// GENERATED from 17502671.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(17502671, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon them from the Graveyard, but their effects are negated.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "hand",
        who: "me",
        op: "=",
        n: 0,
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Infernity General" });
