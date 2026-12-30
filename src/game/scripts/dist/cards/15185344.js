// GENERATED from 15185344.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15185344, (c) => {
  c.ignition({
    range: ["monster"],
    description: "It gains 400 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 400,
        def: 0,
        dur: "permanent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "It gains 600 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 600,
        def: 0,
        dur: "permanent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Return it to the Extra Deck",
    operation: async (g) => {
      await kit_op(g, {
        op: "toExtra",
        sel: {
          t: "target",
        },
      });
      await kit_op(g, {
        op: "draw",
        n: 3,
        who: "me",
      });
    },
  });
}, { name: "Crowned Siclavee" });
