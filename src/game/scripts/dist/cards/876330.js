// GENERATED from 876330.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(876330, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand by sending 1 face-up \"Dragunity\" monster you control to the Graveyard.",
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
}, { name: "Dragunity Arma Mystletainn" });
