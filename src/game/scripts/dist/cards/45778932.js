// GENERATED from 45778932.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(45778932, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Rising Air Current",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All WIND monsters gain 500 ATK and lose 400 DEF.",
    stat: {
      atk: 500,
      def: -400,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "WIND",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Rising Air Current" });
