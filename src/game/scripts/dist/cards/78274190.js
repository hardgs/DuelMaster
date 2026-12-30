// GENERATED from 78274190.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(78274190, (c) => {
  c.ignition({
    range: ["spell"],
    description: "that monster can make a second attack in a row (even if this card leaves the field).",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "attack_twice",
        dur: "end_turn",
      });
    },
  });
}, { name: "Superheavy Samurai General Coral" });
