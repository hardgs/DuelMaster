// GENERATED from 79480466.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(79480466, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If the last material(s) is detached from this card (except during the Damage Step): You can target 3 cards in the GY(s); attach them to this card.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "both",
        filter: [],
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Bazoo the Soul-Devourer" });
