// GENERATED from 66331855.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66331855, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can inflict 300 damage to your opponent.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Morphtronic Datatron" });
