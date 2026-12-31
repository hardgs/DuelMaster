// GENERATED from 16449363.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16449363, (c) => {
  c.ignition({
    range: ["grave"],
    description: "If a monster(s) you control (that mentions \"Junk Warrior\" or is a Synchro Monster with \"Warrior\" in its original name) would be destroyed by battle or card effect, you can banish this card from your field or GY instead.",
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
}, { name: "Scrap Synchron" });
