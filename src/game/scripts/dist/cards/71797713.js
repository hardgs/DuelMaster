// GENERATED from 71797713.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(71797713, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from your hand.",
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
        pos: "attack",
      });
    },
  });
  c.continuous({
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by battle.",
  });
}, { name: "Elementsaber Lapauila Mana" });
