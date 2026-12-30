// GENERATED from 15605085.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15605085, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Normal Summon this card by Tributing 1 \"Genex\" monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Genex Solar" });
