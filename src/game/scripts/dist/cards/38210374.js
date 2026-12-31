// GENERATED from 38210374.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(38210374, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can target 1 face-up Xyz Monster your opponent controls; equip this monster from your hand or your side of the field to that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          isXyz: true,
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If a monster equipped with this card by this effect has no Xyz Materials, destroy that monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Explossum" });
