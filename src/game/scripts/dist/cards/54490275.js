// GENERATED from 54490275.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54490275, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can change this card to face-down Defense Position.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Ghostrick Yuki-onna" });
