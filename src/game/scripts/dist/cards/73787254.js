// GENERATED from 73787254.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73787254, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each face-up \"X-Saber\" monster on the field gains 100 ATK x its Level, and loses 100 DEF x its Level.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["x-saber"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 100,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        dur: "end_turn",
        def: -100,
      });
    },
  });
}, { name: "Saber Vault" });
