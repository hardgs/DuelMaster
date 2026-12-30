// GENERATED from 4914353.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4914353, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card to your zone that monster points to, but it cannot be used as Link Material",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Space Insulator" });
