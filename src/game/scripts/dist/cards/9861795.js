// GENERATED from 9861795.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9861795, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon it from your Graveyard in face-up Defense Position.",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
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
}, { name: "Mogmole" });
