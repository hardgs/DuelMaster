// GENERATED from 30270176.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30270176, (c) => {
  c.ignition({
    range: ["monster"],
    description: "this card can make a second attack during this Battle Phase.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "attack_twice",
        dur: "permanent",
      });
    },
  });
}, { name: "Crimson Nova the Dark Cubic Lord" });
