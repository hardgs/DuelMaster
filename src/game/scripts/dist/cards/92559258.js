// GENERATED from 92559258.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92559258, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can place this card in your Pendulum Zone",
    operation: async (g) => {
      await kit_op(g, {
        op: "pendulumSet",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Servant of Endymion" });
