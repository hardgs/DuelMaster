// GENERATED from 17573739.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(17573739, (c) => {
  c.ignition({
    range: ["hand"],
    description: "you can Special Summon this card (from your hand).",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "opponent",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          faceUp: true,
        },
        n: {
          min: 2,
          max: 99,
          minOnly: true,
        },
      });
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
  c.ignition({
    range: ["monster"],
    description: "that target's effects are negated during this turn.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
}, { name: "Alector, Sovereign of Birds" });
