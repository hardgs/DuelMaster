// GENERATED from 67234805.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67234805, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Each time a monster effect is activated, place 1 Spellstone Counter on this card (max. 2).",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Spellstone",
        n: 1,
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
}, { name: "Powersink Stone" });
