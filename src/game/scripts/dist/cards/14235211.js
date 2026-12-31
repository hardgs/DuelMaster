// GENERATED from 14235211.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(14235211, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can target 1 Dragon Normal Monster you control; equip this monster from your hand or field to that target.",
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
          race: "Dragon",
          kind: "monster",
          isNormal: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If a monster equipped with this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props: ["piercing"],
  });
  c.ignition({
    range: ["monster"],
    description: "If a monster equipped with this card would be destroyed, destroy this card instead.",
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
}, { name: "Rider of the Storm Winds" });
