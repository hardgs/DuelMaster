// GENERATED from 98637386.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98637386, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon that monster to your side of the field, but any battle damage it inflicts to a player is halved.",
    limit: {
      count: 1,
      per: "turn",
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
}, { name: "Goyo Predator" });
