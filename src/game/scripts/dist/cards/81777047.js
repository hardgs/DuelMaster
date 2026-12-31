// GENERATED from 81777047.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(81777047, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Luminous Spark",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All LIGHT monsters gain 500 ATK and lose 400 DEF.",
    stat: {
      atk: 500,
      def: -400,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "LIGHT",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Luminous Spark" });
