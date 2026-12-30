// GENERATED from 43694481.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43694481, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 1500 damage to your opponent.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1500,
        who: "opponent",
      });
    },
  });
}, { name: "Blizzard Falcon" });
