// GENERATED from 88472456.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88472456, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card cannot attack your opponent directly.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "cannot_attack",
        dur: "permanent",
      });
    },
  });
}, { name: "Zombyra the Dark" });
