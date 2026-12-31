// GENERATED from 15270885.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15270885, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If \"Toon World\" on the field is destroyed, destroy this card.",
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
  c.continuous({
    range: ["monster"],
    description: "While you control \"Toon World\" and your opponent controls no Toon Monsters, this card can attack your opponent directly.",
    props: ["direct_attack"],
  });
}, { name: "Toon Goblin Attack Force" });
