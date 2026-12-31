// GENERATED from 92223430.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(92223430, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Elborz, the Sacred Lands of Simorgh",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All WIND Winged Beast monsters on the field gain 300 ATK/DEF.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Winged Beast",
        attribute: "WIND",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Elborz, the Sacred Lands of Simorgh" });
