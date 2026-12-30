// GENERATED from 7407724.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7407724, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card in Defense Position, but banish it when it leaves the field.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Erica the Rikka Fairy" });
