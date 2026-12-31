// GENERATED from 13474291.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13474291, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["monster"],
    description: "If this card is in face-up Defense Position, destroy it.",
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
}, { name: "Cloudian - Storm Dragon" });
