// GENERATED from 81471108.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(81471108, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can target 1 \"Utopia\" monster you control; equip this monster from your hand or your side of the field to that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["utopia"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "It gains 1300 ATK.",
    stat: {
      atk: 1300,
    },
  });
  c.ignition({
    range: ["spell", "field"],
    description: "While this card is equipped to a monster, your opponent cannot target that monster with card effects.",
    condition: (g) => {
      return (g.flag(g.card, "equip") != null);
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If a monster equipped with this card would be destroyed by battle, destroy this card instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "ZW - Tornado Bringer" });
