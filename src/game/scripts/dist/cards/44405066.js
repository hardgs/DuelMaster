// GENERATED from 44405066.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_check_cond, kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(44405066, (c) => {
  c.continuous({
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by card effects while it has Xyz Material.",
  });
  c.ignition({
    range: ["monster"],
    description: "inflict 500 damage to your opponent immediately after it resolves.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "unknown",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
  c.quick({
    range: ["monster"],
    description: "You can detach 1 Xyz Material from this card",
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
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["red-eyes"],
          isNormal: true,
        },
      });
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
}, { name: "Red-Eyes Flare Metal Dragon" });
