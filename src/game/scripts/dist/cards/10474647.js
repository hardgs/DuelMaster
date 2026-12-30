// GENERATED from 10474647.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10474647, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "self",
        },
        key: "atk",
        value: 2500,
      });
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "self",
        },
        key: "atk",
        value: 0,
      });
    },
  });
}, { name: "Depresspard" });
