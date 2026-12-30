// GENERATED from 23776077.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op, kit_pay } from '../kit.js';

export default defineCard(23776077, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 Xyz Material from this card to target 1 monster your opponent controls or is in their Graveyard;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 200,
        def: 0,
        dur: "permanent",
      });
    },
  });
  c.continuous({
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card cannot be destroyed by card effects.",
  });
}, { name: "Hazy Flame Basiltrice" });
