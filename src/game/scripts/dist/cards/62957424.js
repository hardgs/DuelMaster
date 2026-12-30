// GENERATED from 62957424.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(62957424, (c) => {
  c.ignition({
    range: ["monster"],
    description: "destroy this card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          names: ["burning abyss"],
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "spelltrap",
          who: "both",
          kind: "spelltrap",
        },
        n: {
          min: 0,
          max: 0,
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
    description: "You can Special Summon 1 Level 3 DARK Fiend-Type monster from your hand, but its effects are negated.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            race: "Fiend",
            attribute: "DARK",
            level: 3,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Libic, Malebranche of the Burning Abyss" });
