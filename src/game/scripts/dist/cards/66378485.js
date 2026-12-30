// GENERATED from 66378485.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(66378485, (c) => {
  c.ignition({
    range: ["hand"],
    description: "you can Special Summon this card from your hand.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "opponent",
        filter: {
          where: "grave",
          who: "opponent",
          kind: "monster",
          faceUp: true,
          names: ["flamvell"],
          exclude: "neo flamvell origin",
        },
        n: {
          min: 3,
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
}, { name: "Neo Flamvell Origin" });
