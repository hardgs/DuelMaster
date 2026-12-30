// GENERATED from 22609617.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22609617, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card can make a second attack during each Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "attack_twice",
        dur: "permanent",
      });
    },
  });
}, { name: "Mataza the Zapper" });
