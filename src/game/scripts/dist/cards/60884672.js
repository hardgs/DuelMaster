// GENERATED from 60884672.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(60884672, (c) => {
  c.continuous({
    stat: {
      atk: 1000,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            kind: "any",
            names: ["springans"],
          },
        },
      });
    },
    description: "All \"Springans\" Xyz Monsters on the field gain 1000 ATK.",
  });
  c.activate({
    range: ["hand"],
    description: "Special Summon 1 \"Springans\" Xyz Monster from your Extra Deck.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          names: ["springans"],
          isXyz: true,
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
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["springans"],
            isXyz: true,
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
  c.activate({
    range: ["hand"],
    description: "it cannot attack for the rest of this turn (even if this card leaves the field).",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Great Sand Sea - Gold Golgonda" });
