// GENERATED from 4141820.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4141820, (c) => {
  c.ignition({
    range: ["grave"],
    description: "When you Ritual Summon a monster, you can banish this card from your GY as 1 of the monsters required for the Ritual Summon.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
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
}, { name: "Djinn Prognosticator of Rituals" });
