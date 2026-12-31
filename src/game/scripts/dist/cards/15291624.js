// GENERATED from 15291624.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15291624, (c) => {
  c.ignition({
    range: ["grave"],
    description: "If this card would be destroyed by battle or card effect, you can banish 1 Thunder monster from your GY instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            race: "Thunder",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Thunder Dragon Colossus" });
