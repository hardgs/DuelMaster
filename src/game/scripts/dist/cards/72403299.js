// GENERATED from 72403299.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72403299, (c) => {
  c.ignition({
    range: ["monster"],
    description: "add it to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
        },
        pos: "top",
      });
    },
  });
}, { name: "Gishki Diviner" });
